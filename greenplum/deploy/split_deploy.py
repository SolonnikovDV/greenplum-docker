#!/usr/bin/env python3
"""Parse dev_stand/deploy.sql, build dependency graph, emit layered SQL + manifest."""

from __future__ import annotations

import json
import re
import sys
from collections import defaultdict
from dataclasses import dataclass, field
from pathlib import Path
from typing import Dict, List, Optional, Set, Tuple

DEPLOY_ROOT = Path(__file__).resolve().parent
REPO_DEV_STAND = DEPLOY_ROOT.parent.parent
DEPLOY_SQL = REPO_DEV_STAND / "deploy.sql"
LAYERS_DIR = DEPLOY_ROOT / "layers"
MANIFEST_PATH = DEPLOY_ROOT / "manifest.json"
MPP_STUBS_PATH = DEPLOY_ROOT / "02_mpp_stubs.sql"
REPORT_PATH = DEPLOY_ROOT / "deploy_report.md"

INTERNAL_SCHEMAS = {
    "s_grnplm_vd_rozn_ss_core",
    "s_grnplm_vd_rozn_ss_stg",
    "s_grnplm_vd_rozn_ss_exchange",
    "s_grnplm_vd_rozn_ss_reports",
    "s_grnplm_vd_rozn_ss_core_dm",
    "s_grnplm_vd_rozn_ss_external_dm",
}

EXTERNAL_SCHEMAS = {
    "s_grnplm_vd_rozn_mpp_daas_hdp_vd",
    "s_grnplm_vd_rozn_ss_udlprod",
    "s_grnplm_ld_rozn_electron_aaas_dm",
    "s_grnplm_vd_rozn_mpp_aaas_vd",
    "s_grnplm_vd_rozn_mpp_daas_bf_vd",
    "s_grnplm_vd_rozn_mpp_daas_ub_vd",
    "s_grnplm_ld_rozn_electron_s",
}

CREATE_RE = re.compile(
    r"(?im)^\s*create\s+(?:or\s+replace\s+)?(?:unique\s+)?"
    r"(?:if\s+not\s+exists\s+)?"
    r"(function|procedure|table|view|sequence)\s+"
    r"((?:\"[^\"]+\"|[a-z0-9_]+)\.(?:\"[^\"]+\"|[a-z0-9_]+))"
)
INDEX_RE = re.compile(
    r"(?im)^\s*create\s+(?:unique\s+)?index\s+([a-z0-9_]+)\s+on\s+"
    r"((?:\"[^\"]+\"|[a-z0-9_]+)\.(?:\"[^\"]+\"|[a-z0-9_]+))"
)
FILE_MARKER_RE = re.compile(r"^--\s*Файл:\s*(.+)$", re.MULTILINE)
QUALIFIED_RE = re.compile(
    r"\b(s_grnplm_[a-z0-9_]+)\.((?:ext_pxf_[a-z0-9_]+|ext_[a-z0-9_]+|[a-z][a-z0-9_]*))\b",
    re.IGNORECASE,
)
FUNC_CALL_RE = re.compile(
    r"\b(s_grnplm_[a-z0-9_]+)\.([a-z][a-z0-9_]*)\s*\(",
    re.IGNORECASE,
)

LAYER_ORDER = {
    "sequence": "L01_sequences",
    "table_infra": "L02_infra_tables",
    "table": "L03_tables",
    "view": "L04_views",
    "function_srv": "L05a_srv_functions",
    "function_stg": "L05b_stg_functions",
    "function_core": "L05c_core_functions",
    "index": "L06_indexes",
}

INFRA_TABLE_PATTERNS = (
    r"^srv_",
    r"^t_dq_",
    r"^ref_pipeline_procedures$",
    r"^ref_ctl_",
    r"^etl_bk9scn$",
)


@dataclass
class DeployObject:
    qualified_name: str
    schema: str
    name: str
    obj_type: str
    source_file: str
    sql: str
    layer: str
    deps: Set[str] = field(default_factory=set)


def normalize_name(schema: str, name: str) -> str:
    return f"{schema.lower()}.{name.lower()}"


TEMP_TABLE_RE = re.compile(r"\b(?:temporary|temp)\s+table\b", re.IGNORECASE)
DOLLAR_CLOSE_RE = re.compile(r"\$[a-z_]*\$|\$\$\s*$", re.IGNORECASE)


def normalize_sql_statement(sql: str) -> str:
    """Ensure psql can terminate each DDL block (missing ';' after $function$ is common)."""
    sql = sql.strip()
    if not sql:
        return sql
    tail = sql.rstrip()
    if tail.endswith(";"):
        return sql
    if DOLLAR_CLOSE_RE.search(tail):
        return tail + ";\n"
    if re.search(r"(?im)^\s*create\s+", tail):
        return tail + ";\n"
    return sql


def is_skipped_create(body: str, match: re.Match) -> bool:
    line_start = body.rfind("\n", 0, match.start()) + 1
    line_end = body.find("\n", match.start())
    if line_end == -1:
        line_end = len(body)
    line = body[line_start:line_end]
    if TEMP_TABLE_RE.search(line):
        return True
    return False


PATH_TYPE_HINTS: Tuple[Tuple[re.Pattern, str], ...] = (
    (re.compile(r"/functions/", re.I), "function"),
    (re.compile(r"/tables/", re.I), "table"),
    (re.compile(r"/view/", re.I), "view"),
    (re.compile(r"/sequences/", re.I), "sequence"),
)


def path_expected_type(path: str) -> Optional[str]:
    for pattern, obj_type in PATH_TYPE_HINTS:
        if pattern.search(path):
            return obj_type
    return None


def parse_sections(text: str) -> List[Tuple[str, str]]:
    parts = FILE_MARKER_RE.split(text)
    sections: List[Tuple[str, str]] = []
    if parts[0].strip():
        sections.append(("<preamble>", parts[0]))
    i = 1
    while i < len(parts):
        path = parts[i].strip()
        body = parts[i + 1] if i + 1 < len(parts) else ""
        sections.append((path, body))
        i += 2
    return sections


def extract_inline_infra_tables(path: str, body: str) -> List[DeployObject]:
    """Some function source files embed infra DDL before CREATE FUNCTION (e.g. ref_pipeline_procedures)."""
    if path_expected_type(path) != "function":
        return []
    first_fn = re.search(r"(?im)^\s*create\s+(?:or\s+replace\s+)?function\s+", body)
    if not first_fn:
        return []
    preamble = body[: first_fn.start()]
    objects: List[DeployObject] = []
    markers: List[Tuple[int, DeployObject]] = []
    for match in CREATE_RE.finditer(preamble):
        if is_skipped_create(preamble, match):
            continue
        obj_type = match.group(1).lower()
        if obj_type != "table":
            continue
        qualified = match.group(2).replace('"', "")
        if "." not in qualified:
            continue
        schema, name = qualified.split(".", 1)
        schema_l = schema.lower()
        name_l = name.lower()
        if not any(re.search(p, name_l) for p in INFRA_TABLE_PATTERNS):
            continue
        qn = normalize_name(schema_l, name_l)
        markers.append(
            (
                match.start(),
                DeployObject(
                    qualified_name=qn,
                    schema=schema_l,
                    name=name_l,
                    obj_type=obj_type,
                    source_file=path,
                    sql="",
                    layer="L02_infra_tables",
                ),
            )
        )
    markers.sort(key=lambda x: x[0])
    preamble_sql = normalize_sql_statement(preamble.strip())
    for _, obj in markers:
        obj.sql = preamble_sql
        objects.append(obj)
    return objects


def extract_objects_from_section(path: str, body: str) -> List[DeployObject]:
    objects: List[DeployObject] = []
    markers: List[Tuple[int, DeployObject]] = []
    expected_type = path_expected_type(path)

    for match in CREATE_RE.finditer(body):
        if is_skipped_create(body, match):
            continue
        obj_type = match.group(1).lower()
        if expected_type and obj_type != expected_type:
            continue
        qualified = match.group(2).replace('"', "")
        if "." not in qualified:
            continue
        schema, name = qualified.split(".", 1)
        schema_l = schema.lower()
        name_l = name.lower()
        qn = normalize_name(schema_l, name_l)
        markers.append(
            (
                match.start(),
                DeployObject(
                    qualified_name=qn,
                    schema=schema_l,
                    name=name_l,
                    obj_type=obj_type,
                    source_file=path,
                    sql="",
                    layer="",
                ),
            )
        )

    for match in INDEX_RE.finditer(body):
        if expected_type and expected_type != "index":
            continue
        idx_name = match.group(1).lower()
        qualified = match.group(2).replace('"', "")
        schema, name = qualified.split(".", 1)
        schema_l = schema.lower()
        qn = normalize_name(schema_l, idx_name)
        markers.append(
            (
                match.start(),
                DeployObject(
                    qualified_name=qn,
                    schema=schema_l,
                    name=idx_name,
                    obj_type="index",
                    source_file=path,
                    sql="",
                    layer="",
                ),
            )
        )

    markers.sort(key=lambda x: x[0])
    for i, (start, obj) in enumerate(markers):
        end = markers[i + 1][0] if i + 1 < len(markers) else len(body)
        obj.sql = normalize_sql_statement(body[start:end])
        objects.append(obj)
    return objects


def classify_layer(obj: DeployObject) -> str:
    if obj.obj_type == "sequence":
        return "L01_sequences"
    if obj.obj_type == "index":
        return "L06_indexes"
    if obj.obj_type == "table":
        if any(re.search(p, obj.name) for p in INFRA_TABLE_PATTERNS):
            return "L02_infra_tables"
        return "L03_tables"
    if obj.obj_type == "view":
        return "L04_views"
    if obj.obj_type == "function":
        if obj.name.startswith("srv_") or obj.name.startswith("f_srv_") or obj.name.startswith("proc_"):
            return "L05a_srv_functions"
        if obj.schema == "s_grnplm_vd_rozn_ss_stg":
            return "L05b_stg_functions"
        return "L05c_core_functions"
    return "L03_tables"


def collect_dependencies(sql: str, known: Set[str]) -> Set[str]:
    deps: Set[str] = set()
    for schema, name in QUALIFIED_RE.findall(sql):
        qn = normalize_name(schema, name)
        if qn in known:
            deps.add(qn)
    for schema, name in FUNC_CALL_RE.findall(sql):
        qn = normalize_name(schema, name)
        if qn in known and qn != normalize_name(schema, name):
            deps.add(qn)
    return deps


def topo_sort(objects: List[DeployObject]) -> List[DeployObject]:
    names = {o.qualified_name for o in objects}
    indegree: Dict[str, int] = {o.qualified_name: 0 for o in objects}
    children: Dict[str, List[str]] = defaultdict(list)
    for obj in objects:
        for dep in obj.deps:
            if dep in names and dep != obj.qualified_name:
                indegree[obj.qualified_name] += 1
                children[dep].append(obj.qualified_name)
    queue = [o for o in objects if indegree[o.qualified_name] == 0]
    queue.sort(key=lambda o: (o.name, o.qualified_name))
    ordered: List[DeployObject] = []
    by_name = {o.qualified_name: o for o in objects}
    while queue:
        cur = queue.pop(0)
        ordered.append(cur)
        for child in children[cur.qualified_name]:
            indegree[child] -= 1
            if indegree[child] == 0:
                queue.append(by_name[child])
        queue.sort(key=lambda o: (o.name, o.qualified_name))
    if len(ordered) != len(objects):
        remaining = [o for o in objects if o not in ordered]
        remaining.sort(key=lambda o: o.qualified_name)
        ordered.extend(remaining)
    return ordered


def collect_external_refs(text: str, defined: Set[str]) -> Dict[str, Set[str]]:
    external: Dict[str, Set[str]] = defaultdict(set)
    for schema, name in QUALIFIED_RE.findall(text):
        schema_l = schema.lower()
        name_l = name.lower()
        qn = normalize_name(schema_l, name_l)
        if qn in defined:
            continue
        if schema_l in INTERNAL_SCHEMAS and not (
            name_l.startswith("ext_") or name_l.startswith("ext_pxf_")
        ):
            continue
        external[schema_l].add(name_l)
    return external


def emit_mpp_stubs(external: Dict[str, Set[str]]) -> str:
    lines = [
        "-- Layer 0c: minimal upstream stubs for compile-time dependencies",
        "\\set ON_ERROR_STOP on",
        "",
    ]
    for schema in sorted(external.keys()):
        lines.append(f"CREATE SCHEMA IF NOT EXISTS {schema};")
    lines.append("")
    for schema in sorted(external.keys()):
        for name in sorted(external[schema]):
            qn = f"{schema}.{name}"
            if name.startswith("v_") or name.startswith("vw_") or name.startswith("v_stg_"):
                lines.extend(
                    [
                        f"DROP VIEW IF EXISTS {qn} CASCADE;",
                        f"CREATE VIEW {qn} AS SELECT 1::int AS stub_id WHERE false;",
                        "",
                    ]
                )
            else:
                lines.extend(
                    [
                        f"DROP TABLE IF EXISTS {qn} CASCADE;",
                        f"CREATE TABLE {qn} (stub_id int) DISTRIBUTED RANDOMLY;",
                        "",
                    ]
                )
    # typo alias used in deploy.sql (after core tables exist)
    lines.extend(
        [
            "-- alias for typo dm_clnt_marker (view layer may reference before dm_client_marker exists)",
        ]
    )
    return "\n".join(lines)


def emit_internal_stubs(defined: Set[str], text: str) -> str:
    """Stub undefined stg.ext_* / internal tables referenced but not in deploy bundle."""
    missing: Dict[str, Set[str]] = defaultdict(set)
    for schema, name in QUALIFIED_RE.findall(text):
        schema_l = schema.lower()
        name_l = name.lower()
        if schema_l not in INTERNAL_SCHEMAS:
            continue
        qn = normalize_name(schema_l, name_l)
        if qn in defined:
            continue
        if name_l.startswith("ext_") or name_l.startswith("ext_pxf_"):
            missing[schema_l].add(name_l)
    if not missing:
        return ""
    lines = [
        "",
        "-- Layer 0d: internal ext_* stubs (PXF placeholders)",
        "\\set ON_ERROR_STOP on",
        "",
    ]
    for schema in sorted(missing.keys()):
        for name in sorted(missing[schema]):
            qn = f"{schema}.{name}"
            lines.extend(
                [
                    f"DROP TABLE IF EXISTS {qn} CASCADE;",
                    f"CREATE TABLE {qn} (stub_id int) DISTRIBUTED RANDOMLY;",
                    "",
                ]
            )
    return "\n".join(lines)


def write_layers(grouped: Dict[str, List[DeployObject]]) -> None:
    LAYERS_DIR.mkdir(parents=True, exist_ok=True)
    for layer_id in [
        "L01_sequences",
        "L02_infra_tables",
        "L03_tables",
        "L04_views",
        "L05a_srv_functions",
        "L05b_stg_functions",
        "L05c_core_functions",
        "L06_indexes",
    ]:
        objs = grouped.get(layer_id, [])
        path = LAYERS_DIR / f"{layer_id}.sql"
        chunks = [
            f"-- {layer_id}: {len(objs)} objects",
            "\\set ON_ERROR_STOP off",
            "",
        ]
        for obj in objs:
            chunks.append(f"-- source: {obj.source_file}")
            chunks.append(f"-- object: {obj.qualified_name} ({obj.obj_type})")
            chunks.append(obj.sql)
            chunks.append("")
            chunks.append("")
        path.write_text("\n".join(chunks), encoding="utf-8")


def write_report(
    objects: List[DeployObject],
    external: Dict[str, Set[str]],
    grouped: Dict[str, List[DeployObject]],
) -> None:
    by_type: Dict[str, int] = defaultdict(int)
    by_schema: Dict[str, int] = defaultdict(int)
    for obj in objects:
        by_type[obj.obj_type] += 1
        by_schema[obj.schema] += 1
    lines = [
        "# deploy_report.md",
        "",
        "## Summary",
        "",
        f"- Total objects: **{len(objects)}**",
        f"- External stub schemas: **{len(external)}**",
        "",
        "### By type",
        "",
        "| Type | Count |",
        "|------|------:|",
    ]
    for t, c in sorted(by_type.items()):
        lines.append(f"| {t} | {c} |")
    lines.extend(["", "### By schema", "", "| Schema | Count |", "|--------|------:|"])
    for s, c in sorted(by_schema.items()):
        lines.append(f"| {s} | {c} |")
    lines.extend(["", "### Layers", "", "| Layer | Count |", "|-------|------:|"])
    for layer_id in sorted(grouped.keys()):
        lines.append(f"| {layer_id} | {len(grouped[layer_id])} |")
    lines.extend(["", "### External dependencies (stubbed)", ""])
    for schema in sorted(external.keys()):
        names = ", ".join(sorted(external[schema])[:20])
        more = len(external[schema]) - 20
        suffix = f" (+{more} more)" if more > 0 else ""
        lines.append(f"- `{schema}`: {names}{suffix}")
    lines.extend(
        [
            "",
            "## Blockers / notes",
            "",
            "- PXF `ext_*` tables are stubbed as empty tables; runtime ETL still needs PXF.",
            "- MPP stubs provide compile-time only, not production data.",
            "- `deploy.sql` original order is unsafe; use layered deploy via `deploy.sh`.",
            "- `CREATE TEMPORARY TABLE` inside function bodies is ignored by the parser.",
            "- Composite types in `01_types.sql`: tp_log_entry, tp_log_instance, tp_parent_static.",
            "",
            "## Deploy command",
            "",
            "```bash",
            "cd dev_stand",
            "python3 greenplum/deploy/split_deploy.py   # regenerate layers/manifest",
            "bash greenplum/scripts/deploy.sh           # resilient layer deploy",
            "```",
            "",
            "Logs: `greenplum/deploy/logs/*.log`",
            "",
        ]
    )
    REPORT_PATH.write_text("\n".join(lines), encoding="utf-8")


def write_deploy_order(grouped: Dict[str, List[DeployObject]]) -> None:
    path = DEPLOY_ROOT / "DEPLOY_ORDER.md"
    lines = [
        "# DEPLOY_ORDER",
        "",
        "Topological deploy order for `dev_stand/deploy.sql` on Greenplum dev_stand.",
        "",
        "## Layers (run in sequence)",
        "",
        "1. `00_schemas.sql`",
        "2. `01_types.sql`",
        "3. `02_mpp_stubs.sql` (+ internal ext_* stubs)",
    ]
    idx = 4
    for layer_id in [
        "L01_sequences",
        "L02_infra_tables",
        "L03_tables",
    ]:
        count = len(grouped.get(layer_id, []))
        lines.append(f"{idx}. `layers/{layer_id}.sql` ({count} objects)")
        idx += 1
    lines.append(f"{idx}. `03_aliases.sql` (dm_clnt_marker alias)")
    idx += 1
    for layer_id in [
        "L04_views",
        "L05a_srv_functions",
        "L05b_stg_functions",
        "L05c_core_functions",
        "L06_indexes",
    ]:
        count = len(grouped.get(layer_id, []))
        lines.append(f"{idx}. `layers/{layer_id}.sql` ({count} objects)")
        idx += 1
    lines.append(f"{idx}. `verify_deploy.sql`")
    lines.extend(
        [
            "",
            "## Dependency graph (high level)",
            "",
            "```mermaid",
            "flowchart TB",
            "  schemas[00_schemas]",
            "  types[01_types]",
            "  stubs[02_mpp_stubs]",
            "  seq[L01_sequences]",
            "  infra[L02_infra_tables]",
            "  tables[L03_tables]",
            "  views[L04_views]",
            "  srvFn[L05a_srv_functions]",
            "  stgFn[L05b_stg_functions]",
            "  coreFn[L05c_core_functions]",
            "  idx[L06_indexes]",
            "  schemas --> types --> stubs --> seq --> infra --> tables --> views",
            "  views --> srvFn --> stgFn --> coreFn --> idx",
            "```",
            "",
            "## Object categories",
            "",
            "| Layer | Types |",
            "|-------|-------|",
            "| L01 | SEQUENCE |",
            "| L02 | infra TABLE (srv_*, t_dq_*, ref_pipeline) |",
            "| L03 | TABLE |",
            "| L04 | VIEW |",
            "| L05a | srv/proc infrastructure FUNCTION |",
            "| L05b | stg ETL FUNCTION |",
            "| L05c | core business FUNCTION |",
            "| L06 | INDEX |",
            "",
        ]
    )
    path.write_text("\n".join(lines), encoding="utf-8")


def main() -> int:
    if not DEPLOY_SQL.exists():
        print(f"Missing {DEPLOY_SQL}", file=sys.stderr)
        return 1
    text = DEPLOY_SQL.read_text(encoding="utf-8", errors="replace")
    sections = parse_sections(text)
    all_objects: List[DeployObject] = []
    for path, body in sections:
        all_objects.extend(extract_inline_infra_tables(path, body))
        all_objects.extend(extract_objects_from_section(path, body))

    # dedupe by qualified_name keeping last definition
    by_qn: Dict[str, DeployObject] = {}
    for obj in all_objects:
        by_qn[obj.qualified_name] = obj
    objects = list(by_qn.values())
    known = set(by_qn.keys())

    for obj in objects:
        obj.layer = classify_layer(obj)
        obj.deps = collect_dependencies(obj.sql, known)

    grouped: Dict[str, List[DeployObject]] = defaultdict(list)
    for obj in objects:
        grouped[obj.layer].append(obj)
    for layer in grouped:
        grouped[layer] = topo_sort(grouped[layer])

    write_layers(grouped)

    external = collect_external_refs(text, known)
    stub_sql = emit_mpp_stubs(external) + emit_internal_stubs(known, text)
    MPP_STUBS_PATH.write_text(stub_sql, encoding="utf-8")

    manifest = {
        "source": str(DEPLOY_SQL.relative_to(REPO_DEV_STAND)),
        "object_count": len(objects),
        "schemas_internal": sorted(INTERNAL_SCHEMAS),
        "schemas_external_stubbed": sorted(external.keys()),
        "by_type": {},
        "by_layer": {k: len(v) for k, v in sorted(grouped.items())},
        "objects": [
            {
                "name": o.qualified_name,
                "type": o.obj_type,
                "layer": o.layer,
                "source_file": o.source_file,
                "deps": sorted(o.deps),
            }
            for o in sorted(objects, key=lambda x: (x.layer, x.qualified_name))
        ],
        "external_refs": {k: sorted(v) for k, v in sorted(external.items())},
    }
    by_type: Dict[str, int] = defaultdict(int)
    for o in objects:
        by_type[o.obj_type] += 1
    manifest["by_type"] = dict(sorted(by_type.items()))
    MANIFEST_PATH.write_text(json.dumps(manifest, indent=2, ensure_ascii=False), encoding="utf-8")

    write_report(objects, external, grouped)
    write_deploy_order(grouped)
    print(f"Parsed {len(objects)} objects into {len(grouped)} layers")
    print(f"Wrote {MANIFEST_PATH}, {MPP_STUBS_PATH}, layers/, DEPLOY_ORDER.md, deploy_report.md")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
