-- L05a_srv_functions: 31 objects
\set ON_ERROR_STOP off

-- source: greenplum/scripts/stg/functions/f_srv_create_ctl_vars_update_ref_ctl_update_upd.sql
-- object: s_grnplm_vd_rozn_ss_stg.f_srv_create_ctl_vars_update_ref_ctl (function)
create or replace function s_grnplm_vd_rozn_ss_stg.f_srv_create_ctl_vars_update_ref_ctl(
  p_scenariocd text,
  p_ctl_name text,
  p_pxf_server text,
  p_pxf_path text,
  p_range text,
  p_start_dt text,
  p_node text,
  p_batch_size text,
  p_is_increment bool
)
returns void
volatile
security invoker
language plpgsql
as
$$
/**
 * @function s_grnplm_vd_rozn_ss_stg.f_srv_create_ctl_vars_update_ref_ctl
 * @description Обновляет справочник ETL-параметров и генерирует SQL-переменные для указанного сценария.
 *
 * @param {text} p_scenariocd - Уникальный идентификатор сценария ETL (например: 'SCENARIO')
 * @param {text} p_ctl_name - Название контрольного процесса (например: 'SSDWH_sales_ctl')
 * @param {text} p_pxf_server - Имя PXF-сервера для доступа к данным (пример: 'pxf_sales_server')
 * @param {text} p_pxf_path - Путь к данным на PXF-сервере (пример: 'prx_SMD_sab_SMD_databse.SMD_table_name')
 * @param {text} p_range - Временной диапазон данных (пример: interval ('20 days'))
 * @param {text} p_start_dt - Начальная дата обработки (формат: 'YYYY-MM-DD')
 * @param {text} p_node - Имя узла обработки (пример: 'node_01')
 * @param {text} p_batch_size - Размер пакетной обработки (пример: '1000')
 * @param {bool} p_is_increment - Указывает способ загрузки данных из источника (true - инкремент, false - full replace)
 *
 * @behavior
 * 1. Обновляет запись в справочнике `ref_ctl_source_params`:
 *    - Удаляет старые записи для комбинации SCENARIO
 *    - Вставляет новые параметры
 *
 * 2. Генерирует динамические SQL-переменные в таблице `etl_bk9scn`:
 *    - Удаляет предыдущие переменные с маркером /*var*/
 *    - Создает новые переменные на основе JSON-конфигурации:
 *      [
 *        {"attribute": "pxf_server", "variable": "ETL_STATE_pxf_server", ...},
 *        ...
 *      ]
 *
 * @note
 * - Генерируемые SQL-переменые используются в последующих этапах ETL-пайплайна
 */

declare
  var_definition record;
  var_definition_dq record;
  var_sql_level int := 0;
  var_definitions jsonb := '[
    {"attribute": "pxf_server", "variable": "ETL_STATE_pxf_server", "source_table": "ref_ctl_source_params"},
    {"attribute": "pxf_subscription", "variable": "ETL_STATE_subscription", "source_table": "ref_ctl_source_params"},
    {"attribute": "start_dt", "variable": "ETL_STATE_start_dt", "source_table": "ref_ctl_source_params"},
    {"attribute": "end_dt", "variable": "ETL_STATE_end_dt", "source_table": "ref_ctl_source_params"},
    {"attribute": "node", "variable": "ETL_STATE_node", "source_table": "ref_ctl_source_params"},
    {"attribute": "batch_size", "variable": "ETL_STATE_batch_size", "source_table": "ref_ctl_source_params"}
  ]';
  var_definitions_dq jsonb := '[
    {"attribute": "stg_table_name", "variable": "ETL_STATE_stg_table_name", "source_table": "log_source_stat"},
    {"attribute": "func_name", "variable": "ETL_STATE_func_name", "source_table": "log_source_stat"}
  ]';
begin
  -- Обновление справочника ref_ctl_source_params
  delete from s_grnplm_vd_rozn_ss_stg.ref_ctl_source_params
  where scenariocd = p_scenariocd and ctl_name = p_ctl_name;

  insert into s_grnplm_vd_rozn_ss_stg.ref_ctl_source_params
  values (
    p_scenariocd,
    p_ctl_name,
    p_pxf_server,
    p_pxf_path,
    p_range,
    p_start_dt,
    p_node,
    p_batch_size,
    p_is_increment
  );

  -- Удаление старых переменных типа /*var*/
  delete from s_grnplm_vd_rozn_ss_stg.etl_bk9scn
  where scenariocd = p_scenariocd
  and split_part(sql_line, '/', 2) = '*var*';

  -- Генерация новых переменных
  for var_definition in select * from jsonb_populate_recordset(null::record, var_definitions) -- 6 переменных
  as (attribute text, variable text, source_table text)
  loop
    var_sql_level := var_sql_level + 1; -- в цикле var_sql_level примет значения от 1 до 6

    insert into s_grnplm_vd_rozn_ss_stg.etl_bk9scn (
      dmmartcd,
      scenariocd,
      sql_level,
      sql_thread,
      sql_order,
      sql_line,
      description
    ) values (
        's_grnplm_vd_rozn_ss_stg',
        p_scenariocd,
        var_sql_level,
        1,
        1,
        format(
          $f$
          /*var*/ SELECT %I as %s
          FROM s_grnplm_vd_rozn_ss_stg.%I
          WHERE scenariocd = %L AND ctl_name = %L
          $f$,
          var_definition.attribute,
          var_definition.variable,
          var_definition.source_table,
          p_scenariocd,
          p_ctl_name
        ),
        'stage'
    );
  end loop;

  -- Генерация новых переменных для DQ
  var_sql_level = var_sql_level + 1; -- увеличиваем счетчик стартовой позиции на 2
  for var_definition_dq in select * from jsonb_populate_recordset(null::record, var_definitions_dq) -- 2 перменных для DQ
  as (attribute text, variable text, source_table text)
  loop
    var_sql_level := var_sql_level + 1; -- в цикле var_sql_level примет значения от 8 до 9

    insert into s_grnplm_vd_rozn_ss_stg.etl_bk9scn (
      dmmartcd,
      scenariocd,
      sql_level,
      sql_thread,
      sql_order,
      sql_line,
      description
    ) values (
        's_grnplm_vd_rozn_ss_stg',
        p_scenariocd,
        var_sql_level,
        1,
        1,
        format(
          $f$
          /*var*/ SELECT %I as %s
          FROM s_grnplm_vd_rozn_ss_stg.%I
          WHERE scenario = %L AND ctl_name = %L
          $f$,
          var_definition_dq.attribute,
          var_definition_dq.variable,
          var_definition_dq.source_table,
          p_scenariocd,
          p_ctl_name
        ),
        'stage'
    );
  end loop;

  return ;
end;
$$;


-- source: greenplum/scripts/stg/functions/f_srv_is_valid_date.sql
-- object: s_grnplm_vd_rozn_ss_stg.f_srv_is_valid_date (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_stg.f_srv_is_valid_date(str text)
 RETURNS boolean
 LANGUAGE plpgsql
AS $function$
/**
 * Проверяет, может ли переданная строка быть корректно преобразована в тип данных `date` или `timestamp`.
 *
 * Функция последовательно выполняет две проверки:
 * 1. Попытка преобразовать строку в `timestamp`. Если успешно — возвращает `true`.
 * 
 * Исключения, возникающие при преобразовании, игнорируются, и выполнение продолжается.
 *
 * @param str Строка, которую необходимо проверить на соответствие формату даты или временной метки.
 * @return `true`, если строка может быть преобразована в `date` или `timestamp`; `false` в противном случае.
 *
 * @example
 * SELECT s_grnplm_vd_rozn_ss_stg.f_srv_is_valid_date('2025-04-05'); -- true
 * SELECT s_grnplm_vd_rozn_ss_stg.f_srv_is_valid_date('invalid-date'); -- false
 */
begin
  -- проверяем можно ли преобразовать к timestamp
  perform str::timestamp;
  return true;

  exception when others then
  raise notice 'Invalid data format: %', str;
    return false;
end;
$function$;



-- source: greenplum/scripts/core/functions/f_srv_stg_proxy_parse_date_param.sql
-- object: s_grnplm_vd_rozn_ss_core.f_srv_stg_proxy_parse_date_param (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.f_srv_stg_proxy_parse_date_param(p_date_string character varying, p_param_type character varying)
 RETURNS date
 LANGUAGE plpgsql
AS $function$
/**
 * @function parse_date_param
 * @description Преобразует строковый параметр даты в тип DATE
 *
 * @param {varchar} p_date_string - Входная строка с датой
 * @param {varchar} [p_param_type='start'] - Тип параметра ('start'/'end')
 *
 * @returns {date} Результат парсинга
 *
 * @throws Исключения при некорректном формате входных данных
 *
 * @example
 * SELECT parse_date_param('current_date - 1 month', 'end');
 * SELECT parse_date_param('2025-01-01', 'start');
 */
declare 
  v_result date;
  re_match text[];
begin
  case
    -- Обработка пустых значений
    when p_date_string is null or p_date_string = '' then
      v_result := case
                  when p_param_type = 'start' then current_date - interval '150 days'
                  else current_date
                 end;

    -- Форматы с current_date
    when p_date_string ~* '^current_date\s*-\s*(\d+)\s+(day|month|year)s?$' then
      re_match := regexp_matches(p_date_string, '^current_date\s*-\s*(\d+)\s+(day|month|year)s?$', 'i');
      v_result := current_date - (re_match[1] || ' ' || re_match[2])::interval;

    -- Форматы с явной датой
    when p_date_string ~* '^(\d{4}-\d{2}-\d{2})\s*-\s*(\d+)\s+(day|month|year)s?$' then
      re_match := regexp_matches(p_date_string, '^(\d{4}-\d{2}-\d{2})\s*-\s*(\d+)\s+(day|month|year)s?$', 'i');
      v_result := re_match[1]::date - (re_match[2] || ' ' || re_match[3])::interval;

    -- Простая дата
    when p_date_string = 'current_date' then
      v_result := current_date;

    when p_date_string ~ '^\d{4}-\d{2}-\d{2}$' then
      v_result := p_date_string::date;

    else
      raise exception 'Некорректный формат параметра %: "%"',
        case when p_param_type = 'start' then 'p_start_dt' else 'p_end_dt' end,
        p_date_string;
  end case;

  return v_result;
end;
$function$;



-- source: greenplum/scripts/core/functions/srv_add_log_entry.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_add_log_entry (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_add_log_entry(INOUT p_log_item s_grnplm_vd_rozn_ss_core.tp_log_instance, p_message_txt text, p_event_type_cd character varying)
 RETURNS s_grnplm_vd_rozn_ss_core.tp_log_instance
 LANGUAGE plpgsql
 IMMUTABLE
AS $function$
begin
    p_log_item.log_entries_arr[coalesce(array_upper(p_log_item.log_entries_arr,1),0)+1]:=(p_message_txt,p_event_type_cd,clock_timestamp() at time zone 'msk')::s_grnplm_vd_rozn_ss_core.tp_log_entry;
end;
$function$;



-- source: greenplum/scripts/core/functions/srv_add_log_error.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_add_log_error (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_add_log_error(INOUT p_log_item s_grnplm_vd_rozn_ss_core.tp_log_instance, p_sqlstate text, p_errortext text)
 RETURNS s_grnplm_vd_rozn_ss_core.tp_log_instance
 LANGUAGE plpgsql
 IMMUTABLE
AS $function$
begin
    p_log_item.log_entries_arr[coalesce(array_upper(p_log_item.log_entries_arr,1),0)+1]:=(
        'ErrorState='||p_sqlstate||'; ErrorText='||p_errortext
         ,'ERROR'
         ,clock_timestamp() at time zone 'msk')::s_grnplm_vd_rozn_ss_core.tp_log_entry;
end
$function$;



-- source: greenplum/scripts/core/functions/srv_check_func_status.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_check_func_status (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_check_func_status(p_is_exception character varying, p_thread_name text)
 RETURNS void
 LANGUAGE plpgsql
AS $function$
	
  declare
    v_max_run_id bigint;
    v_func_call text;
    v_func_name text;
    v_error_text text;
    v_error_messages text := '';
  begin
    -- Получаем список всех функций для указанного потока
    for v_func_call in
      select sql_line
      from s_grnplm_vd_rozn_ss_stg.etl_bk9scn
      where scenariocd = p_thread_name and sql_line ~ '^select .*\.'
    loop
      -- Извлекаем имя функции из строки с помощью регулярного выражения
      v_func_name := regexp_replace(v_func_call, '^select\s+.*\.(\w+)\s*\(.*$', '\1');
      -- Удаляем лишние пробелы (на случай, если они есть)
      v_func_name := trim(v_func_name);

      raise notice 'v_func_name: %', v_func_name;

      -- Выбираем максимальное значение run_id для каждой функции
      select max(run_id) into v_max_run_id
      from s_grnplm_vd_rozn_ss_core.srv_procedure_log
      where procedure_nm = v_func_name;

      -- Проверяем наличие ошибок для этого run_id и функции
      execute format('
        select error_text from s_grnplm_vd_rozn_ss_core.srv_save_run_id
        where run_id = %L and func_name = %L and event_type_cd = ''ERROR''',
        v_max_run_id, v_func_name) into v_error_text;

      raise notice 'v_error_text: %', v_error_text;

      if v_error_text is not null then
        v_error_messages := E'\n'||v_error_messages || format(E'%s: %s, \n', v_func_name, v_error_text);
      end if;
    end loop;

    -- блок вырброса ислючения на уровне CTL
    if p_is_exception = 'true' then -- флаг включения функции сброса CTL потока
      if v_error_messages <> '' then
        raise exception '%', rtrim(v_error_messages, ', ');
      end if;
    end if;

  end;

$function$;



-- source: greenplum/scripts/core/functions/srv_create_external_table.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_create_external_table (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_create_external_table(fields_list text, pxf_server text, pxr_table_name text, ext_pref_name character varying)
 RETURNS text
 LANGUAGE plpgsql
AS $function$
	/*
 Сервисная функция создания внешней таблицы из hadoop через pxf сервер
 Солонников Дмитрий
 2024-10-09
 */
declare
    -- имя внешней таблицы на GP
    v_ext_table_name varchar := format('s_grnplm_vd_rozn_ss_stg.ext_%s_%s', ext_pref_name, split_part(pxr_table_name, '.', 2));
    v_pxf_db_name varchar := split_part(pxr_table_name, '.', 1);
    v_pxf_table_name varchar := split_part(pxr_table_name, '.', 2);
begin
    execute
        format(
            'DROP EXTERNAL TABLE IF EXISTS %s;
            CREATE EXTERNAL TABLE %s (
                %s
            )
            LOCATION(''pxf://%s.%s?PROFILE=hive&SERVER=%s'')
            ON ALL
            FORMAT ''CUSTOM'' (formatter = ''pxfwritable_import'')
            ENCODING ''UTF8'';
						',
            v_ext_table_name, v_ext_table_name, fields_list, v_pxf_db_name, v_pxf_table_name, pxf_server, v_ext_table_name
        );
    return v_ext_table_name;
end;
$function$;



-- source: greenplum/scripts/core/functions/srv_create_log.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_create_log (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_create_log(p_procedure_nm text, p_run_id bigint DEFAULT nextval('s_grnplm_vd_rozn_ss_core.sq_procedure_run_id'::regclass))
 RETURNS s_grnplm_vd_rozn_ss_core.tp_log_instance
 LANGUAGE plpgsql
 IMMUTABLE
AS $function$
	
	
declare
    l_log_item s_grnplm_vd_rozn_ss_core.tp_log_instance;
begin
    l_log_item.run_id:=p_run_id;
    l_log_item.procedure_nm:=p_procedure_nm;
    l_log_item.log_entries_arr:=array[]::s_grnplm_vd_rozn_ss_core.tp_log_entry[];

    return l_log_item;
end;


$function$;



-- source: greenplum/scripts/core/functions/srv_get_parameter_value.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_get_parameter_value (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_get_parameter_value(p_process_cd character varying, p_parameter_cd character varying)
 RETURNS text
 LANGUAGE sql
 SET search_path TO 's_grnplm_vd_rozn_ss_core'
AS $function$
	
    select parameter_value_txt from s_grnplm_vd_rozn_ss_core.srv_etl_params where parameter_cd=p_parameter_cd and process_cd=p_process_cd;

$function$;



-- source: greenplum/scripts/core/functions/srv_last_day.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_last_day (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_last_day(date)
 RETURNS date
 LANGUAGE sql
 IMMUTABLE
AS $function$
select (cast(date_trunc('month', $1) as date)  + interval '1 month - 1 day')::date;

$function$;



-- source: greenplum/scripts/core/functions/srv_first_day.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_first_day (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_first_day(date)
 RETURNS date
 LANGUAGE sql
 IMMUTABLE
AS $function$
select (s_grnplm_vd_rozn_ss_core.srv_last_day($1) + interval'1 day' - interval'1 month')::date;

$function$;



-- source: greenplum/scripts/core/functions/srv_last_mnth_day_on_dt.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_last_mnth_day_on_dt (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_last_mnth_day_on_dt(p_date_dt date)
 RETURNS date
 LANGUAGE sql
 IMMUTABLE
AS $function$
/*
Вычисляется последний день месяца до p_date_dt включительно.
Если p_date_dt уже является последним днём, то не изменяется. Иначе - последняя дата предыдущего месяца.  
*/
select (date_trunc('month', p_date_dt + interval '1 day') - interval '1 day')::date

$function$;



-- source: greenplum/scripts/core/functions/srv_save_log.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_save_log (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_save_log(INOUT p_log_item s_grnplm_vd_rozn_ss_core.tp_log_instance)
 RETURNS s_grnplm_vd_rozn_ss_core.tp_log_instance
 LANGUAGE plpgsql
AS $function$
begin
    insert into s_grnplm_vd_rozn_ss_core.srv_procedure_log(run_id
     ,event_ts
     ,procedure_nm
     ,event_type_cd
     ,event_txt)
    select p_log_item.run_id
     ,u_le.event_ts
     ,p_log_item.procedure_nm
     ,u_le.event_type_cd
     ,u_le.message_txt
    from unnest(p_log_item.log_entries_arr) u_le;

    p_log_item.log_entries_arr:=array[]::s_grnplm_vd_rozn_ss_core.tp_log_entry[];
end;
$function$;



-- source: greenplum/scripts/core/functions/srv_change_owner.sql
-- object: s_grnplm_vd_rozn_ss_stg.f_srv_change_owner (function)
create or replace function s_grnplm_vd_rozn_ss_stg.f_srv_change_owner(
  p_schema_name varchar(100),
  p_table_name varchar(100),
  p_new_owner_name varchar(100)
)
returns bool
volatile
set search_path = "s_grnplm_vd_rozn_ss_core, s_grnplm_vd_rozn_ss_stg"
security invoker
language plpgsql
as
$$
declare
  l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;
  l_run_func_name constant varchar := 'f_srv_change_owner';
  v_old_owner_name varchar(100);

begin

  -- Инициализация логирования
  l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(l_run_func_name);
  -- Запись старта
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
      l_log,
      'table_to_drop = '||p_table_name,
      'START'
  );

  execute format($f$
    drop table %I.%I cascade;
    $f$,
    p_schema_name, p_table_name
    );

  -- Логирование успешного завершения
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, left(('DROP: '||p_table_name)::VARCHAR, 64), 'SUCCESS');
  l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

  return true;

  exception
    when others then
    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_error(
        l_log,
        SQLSTATE,
        'ERROR: ' || SQLERRM
    );
    l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

    -- вставка данных в служебную таблицу для ошибок
    insert into s_grnplm_vd_rozn_ss_core.srv_save_run_id
    values (l_log.run_id, l_run_func_name, 'ERROR', SQLSTATE||', '||SQLERRM);

    return false;

end;
$$;


-- source: greenplum/scripts/core/functions/f_srv_check_source.sql
-- object: s_grnplm_vd_rozn_ss_core.f_srv_check_source (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.f_srv_check_source(p_scenario text, p_check_scenario text, chck_dt_start text, chck_dt_end text)
RETURNS text
LANGUAGE plpgsql
VOLATILE
AS $$

declare
  l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;
  l_run_func_name constant text := 'f_srv_check_source';
  --p_scenario text /*:= 'BOJEDETAISH'*/; 				  -- сценарий таргета
  p_tg_create timestamp; 								  -- дата рассчета таргета для сравнения
  --p_check_scenario text /*:= 'CXPACKAGE;CXPACKAGE1'*/;  -- сценарий источника
  p_scenario_name text; 								  --сценарий для цикла
  p_scenario_names text[]; 							      --массив сценариев источников
  p_date_chk_start date /*:= '2026-01-10'*/; 			  --дата начала инкремента
  p_date_chk_end date /*:='2026-01-11'*/; 				  --дата конца инкремента
  p_result_ready text;								      --статус рассчета источника
  p_result_create timestamp; 							  --время рассчета источника
  p_dt_type date;										  --дата окончания инкремента источника
  p_bad_scenario text :='' ;							  --счетчик не готовых сценариев
  err_text text;										  --Вывод ошибок
  min_dt date;										      --минимально доступнай дата
  max_dt date;										      --максимально доступная дата
  max_created timestamp;								  --последняя успешная загрузка
  type_crit text;                                         --Тип критичности C критично W не критично
begin
  l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(l_run_func_name||'_'||p_scenario);
  -- Запись старта
  p_date_chk_start:= chck_dt_start::date;
  p_date_chk_end:=chck_dt_end date;
  --raise notice '%_%', l_run_func_name,p_scenario;

  --Запишем последнюю дату расчета нашего таргета для сравнивания источников без отчетных дат
  select max(created_at) into  p_tg_create
  from s_grnplm_vd_rozn_ss_stg.log_source_stat
  where scenario = p_scenario and is_ready_status = true;

  p_tg_create:= coalesce(p_tg_create, '1800-01-01 00:00:00.000');

  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
  l_log,
  'Check scenario: '||p_scenario||' for date_start= ' || p_date_chk_start || ' date_end= '||p_date_chk_end||' date_update= '||p_tg_create,
  'START');

  --RAISE NOTICE 'Check scenario: % for date_start= % date_end = % date_update = %', p_scenario,p_date_chk_start,p_date_chk_end, p_tg_create;

  -- Собираем с источников статусы рассчетов
  IF p_check_scenario IS NOT NULL AND p_check_scenario != '' THEN
    p_scenario_names := string_to_array(trim(p_check_scenario), ';');
    FOREACH p_scenario_name IN ARRAY p_scenario_names
    loop
      type_crit := trim(regexp_replace(split_part(p_scenario_name,':',2),'\s','','g'));
      p_scenario_name := trim(regexp_replace(split_part(p_scenario_name,':',1),'\s','','g'));
    -- Ищем последний успешный рассчет источника, который подходит для инкремента
      IF p_scenario_name != '' then
        select is_ready_status,end_dt,created_at
        into p_result_ready, p_dt_type, p_result_create
        from (
          select is_ready_status::text,end_dt,created_at,
            row_number() over (partition by scenario order by created_at desc) as rn
          from s_grnplm_vd_rozn_ss_stg.log_source_stat
          where
            scenario = p_scenario_name and
            start_dt <= p_date_chk_start and
            end_dt >=p_date_chk_end and
            is_ready_status is true
        ) a where rn =1;
      --пишем доступные даты
        select min(start_dt),max(end_dt), max(created_at)
        into min_dt, max_dt, max_created
        from s_grnplm_vd_rozn_ss_stg.log_source_stat
        where
          scenario = p_scenario_name and is_ready_status is true;

        p_result_ready:=	coalesce(p_result_ready, 'false'); --если данных нет то false
        p_result_create:= 	coalesce(p_result_create,max_created, '1800-01-01 00:00:00.000'); --если данных нет то минимально возможная
        p_dt_type:= 		coalesce(p_dt_type,	max_dt, '1800-01-01');
        --RAISE NOTICE 'Scenario: % = % in % dt =%', p_scenario_name, p_result_ready,p_result_create,p_dt_type;

        if (p_dt_type <> '9999-12-21' and p_result_ready = 'true') or
          (p_dt_type = '9999-12-21' and p_result_create > p_tg_create and p_result_ready = 'true')
        then --Если источник инкрементный, то проверяем успешность рассчета
          RAISE NOTICE 'Scenario: % is ready  exist_dt = % created_dt = %', p_scenario_name, p_dt_type,p_result_create;
          l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
          l_log,
          'Scenario: '||p_scenario_name|| ' is ready: max_dt = ' || p_dt_type || ' created_dt = '||p_result_create,
          'INFO');
        elseif type_crit ='W' then
          RAISE NOTICE 'Scenario: % not ready and not critical exist_dt = % created_dt = %', p_scenario_name, p_dt_type,p_result_create;
          l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
          l_log,
          'Scenario: '||p_scenario_name|| ' not ready: max_dt = ' || p_dt_type || ' created_dt = '||p_result_create,
          'WARN');
        else
          RAISE NOTICE 'Scenario: % not ready exist_dt = % created_dt = %', p_scenario_name, p_dt_type,p_result_create;
            p_bad_scenario:= trim(p_scenario_name ||'; '|| p_bad_scenario);
          RAISE notice '%',p_bad_scenario;
            err_text:= 'Source not ready: '|| p_bad_scenario;
          RAISE notice '%',err_text;
            l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
            l_log,
            'Scenario: '||p_scenario_name|| ' is not ready: min_dt = '||min_dt||' max_dt = ' || p_dt_type || ' last created_dt = '||p_result_create,
            'ERROR');
        end if;

      END IF;
    END LOOP;
  END IF;
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Check complete', 'SUCCESS');
  l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

    if err_text <> '' then
      insert into s_grnplm_vd_rozn_ss_core.srv_save_run_id
      values (l_log.run_id, l_run_func_name||'_'||p_scenario, 'ERROR',err_text);

    end if;

  return err_text;

exception when others then
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_error(
  l_log,
  SQLSTATE,
  'ERROR: ' || SQLERRM
  );
  l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

  err_text:= sqlstate||' '||sqlerrm;

-- вставка данных в служебную таблицу для ошибок
  insert into s_grnplm_vd_rozn_ss_core.srv_save_run_id
  values (l_log.run_id, l_run_func_name||'_'||p_scenario, 'ERROR', SQLSTATE||', '||SQLERRM);

return err_text;

end
$$;



-- source: greenplum/scripts/core/functions/f_srv_check_source_raise_error.sql
-- object: s_grnplm_vd_rozn_ss_core.f_srv_check_source_raise_error (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.f_srv_check_source_raise_error(p_scenario text, p_check_scenario text, chck_dt_start text, chck_dt_end text)
RETURNS void
LANGUAGE plpgsql
VOLATILE
AS $$

declare
  err_text text;
begin

  err_text:= s_grnplm_vd_rozn_ss_core.f_srv_check_source(p_scenario, p_check_scenario, chck_dt_start, chck_dt_end);
  if err_text is not null
  then raise exception '%',err_text;
  end IF;

end
$$;



-- source: greenplum/scripts/core/functions/f_srv_drop_object_def.sql
-- object: s_grnplm_vd_rozn_ss_core.f_srv_drop_object_def (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.f_srv_drop_object_def(p_function text, p_table text, p_ext_table text, p_view text)
RETURNS bool
LANGUAGE plpgsql
SECURITY definer

AS $$

DECLARE

    obj_name text;
    obj_names text[];
    obj_type text;
    l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;
    l_run_func_name varchar := 'f_srv_drop_object_def';

BEGIN

    l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(l_run_func_name);
    -- Запись старта
    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
    l_log,
    'Start function',
    'START'
    );
    -- Обработка функций
    IF p_function IS NOT NULL AND p_function != '' THEN
        obj_names := string_to_array(trim(both ';' from p_function), ';');
        FOREACH obj_name IN ARRAY obj_names
        LOOP
            obj_name := trim(obj_name);
                IF obj_name != '' THEN
                    EXECUTE 'DROP FUNCTION IF EXISTS ' || obj_name ;
                    RAISE NOTICE 'Dropped function: %', obj_name;

                    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
                    l_log,
                    'Dropped function: '|| obj_name,
                    'INFO');
                END IF;
        END LOOP;
    END IF;

    -- Обработка таблиц

    IF p_table IS NOT NULL AND p_table != '' THEN
        obj_names := string_to_array(trim(both ';' from p_table), ';');
        FOREACH obj_name IN ARRAY obj_names
        LOOP
            obj_name := trim(obj_name);
                IF obj_name != '' THEN
                    EXECUTE 'DROP TABLE IF EXISTS ' || obj_name  ;
                    RAISE NOTICE 'Dropped table: %', obj_name;

                    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
                    l_log,
                    'Dropped table: '|| obj_name,
                    'INFO');

                END IF;
        END LOOP;
    END IF;

    -- Обработка внешних таблиц

    IF p_ext_table IS NOT NULL AND p_ext_table != '' THEN
        obj_names := string_to_array(trim(both ';' from p_ext_table), ';');
        FOREACH obj_name IN ARRAY obj_names
        LOOP
            obj_name := trim(obj_name);
                IF obj_name != '' THEN
                    EXECUTE 'DROP EXTERNAL TABLE IF EXISTS ' || obj_name ;
                    RAISE NOTICE 'Dropped external table: %', obj_name;

                    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
                    l_log,
                    'Dropped external table: '|| obj_name,
                    'INFO');
                END IF;
        END LOOP;
    END IF;

    -- Обработка представлений

    IF p_view IS NOT NULL AND p_view != '' THEN
        obj_names := string_to_array(trim(both ';' from p_view), ';');
        FOREACH obj_name IN ARRAY obj_names
        LOOP
            obj_name := trim(obj_name);
            IF obj_name != '' THEN
                EXECUTE 'DROP VIEW IF EXISTS ' || obj_name || ;
                RAISE NOTICE 'Dropped view: %', obj_name;
                l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
                l_log,
                'Dropped view table: '|| obj_name,
                'INFO');
            END IF;
        END LOOP;
    END IF;
    RAISE NOTICE 'Drop objects completed successfully';
    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
    l_log,
    'Completed drop objects',
    'SUCCESS');
    l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
    return true;

    exception when others then
    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_error(l_log, SQLSTATE, SQLERRM);
    l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
    return false;

END;
$$
EXECUTE ON ANY;


-- source: greenplum/scripts/core/functions/f_srv_drop_object_inv.sql
-- object: s_grnplm_vd_rozn_ss_core.f_srv_drop_object_inv (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.f_srv_drop_object_inv(p_function text, p_table text, p_ext_table text, p_view text)
RETURNS bool
LANGUAGE plpgsql
SECURITY invoker

AS $$

DECLARE

    obj_name text;
    obj_names text[];
    obj_type text;
    l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;
    l_run_func_name varchar := 'f_srv_drop_object_inv';

BEGIN

    l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(l_run_func_name);
    -- Запись старта
    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
    l_log,
    'Start function',
    'START'
    );
    -- Обработка функций
    IF p_function IS NOT NULL AND p_function != '' THEN
        obj_names := string_to_array(trim(both ';' from p_function), ';');
        FOREACH obj_name IN ARRAY obj_names
        LOOP
            obj_name := trim(obj_name);
                IF obj_name != '' THEN
                    EXECUTE 'DROP FUNCTION IF EXISTS ' || obj_name ;
                    RAISE NOTICE 'Dropped function: %', obj_name;

                    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
                    l_log,
                    'Dropped function: '|| obj_name,
                    'INFO');
                END IF;
        END LOOP;
    END IF;

    -- Обработка таблиц

    IF p_table IS NOT NULL AND p_table != '' THEN
        obj_names := string_to_array(trim(both ';' from p_table), ';');
        FOREACH obj_name IN ARRAY obj_names
        LOOP
            obj_name := trim(obj_name);
                IF obj_name != '' THEN
                    EXECUTE 'DROP TABLE IF EXISTS ' || obj_name  ;
                    RAISE NOTICE 'Dropped table: %', obj_name;

                    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
                    l_log,
                    'Dropped table: '|| obj_name,
                    'INFO');

                END IF;
        END LOOP;
    END IF;

    -- Обработка внешних таблиц

    IF p_ext_table IS NOT NULL AND p_ext_table != '' THEN
        obj_names := string_to_array(trim(both ';' from p_ext_table), ';');
        FOREACH obj_name IN ARRAY obj_names
        LOOP
            obj_name := trim(obj_name);
                IF obj_name != '' THEN
                    EXECUTE 'DROP EXTERNAL TABLE IF EXISTS ' || obj_name ;
                    RAISE NOTICE 'Dropped external table: %', obj_name;

                    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
                    l_log,
                    'Dropped external table: '|| obj_name,
                    'INFO');
                END IF;
        END LOOP;
    END IF;

    -- Обработка представлений

    IF p_view IS NOT NULL AND p_view != '' THEN
        obj_names := string_to_array(trim(both ';' from p_view), ';');
        FOREACH obj_name IN ARRAY obj_names
        LOOP
            obj_name := trim(obj_name);
            IF obj_name != '' THEN
                EXECUTE 'DROP VIEW IF EXISTS ' || obj_name || ;
                RAISE NOTICE 'Dropped view: %', obj_name;
                l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
                l_log,
                'Dropped view table: '|| obj_name,
                'INFO');
            END IF;
        END LOOP;
    END IF;
    RAISE NOTICE 'Drop objects completed successfully';
    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
    l_log,
    'Completed drop objects',
    'SUCCESS');
    l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
    return true;

    exception when others then
    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_error(l_log, SQLSTATE, SQLERRM);
    l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
    return false;

END;
$$
EXECUTE ON ANY;


-- source: greenplum/scripts/core/functions/f_srv_drop_object.sql
-- object: s_grnplm_vd_rozn_ss_core.f_srv_drop_object (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.f_srv_drop_object(p_function text ,p_table text,p_ext_table text,p_view text)
RETURNS bool
LANGUAGE plpgsql
security invoker

AS $$
DECLARE
    obj_name text;
    obj_names text[];
    obj_type text;
    obj_schema text;
    obj_short_name text;
    l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;
    l_run_func_name varchar := 'f_srv_drop_object';
BEGIN
    l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(l_run_func_name);
    -- Запись старта
    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
    l_log,
    'Start function',
    'START'
    );

    -- Обработка функций
    IF p_function IS NOT NULL AND p_function != '' THEN
        obj_names := string_to_array(trim(both ';' from p_function), ';');
        FOREACH obj_name IN ARRAY obj_names
        LOOP
            obj_name := trim(obj_name);
            IF obj_name != '' THEN
                if
                    (select
                        pg_get_userbyid(proowner)
                    from pg_namespace a
                    left join pg_proc b
                         on a.oid = b.pronamespace
                    where
                        b.proname = split_part(split_part(obj_name, '.',2),'(',1) and
                        a.nspname = split_part(obj_name, '.',1) and
                        array_length(
                                    regexp_split_to_array(
                                    substring(obj_name, '\w+\.\w+\((.*)\)'),','), 1) = b.pronargs
                    ) like '%ppl'
                then
                    perform s_grnplm_vd_rozn_ss_core.f_srv_drop_object_def(obj_name,'','','');
                    RAISE NOTICE 'Dropped function def: %', obj_name;
                else
                    perform s_grnplm_vd_rozn_ss_core.f_srv_drop_object_inv(obj_name,'','','');
                    RAISE NOTICE 'Dropped function: %', obj_name;
                end if;
            END IF;
        END LOOP;
    END IF;

    -- Обработка таблиц
    IF p_table IS NOT NULL AND p_table != '' THEN
        obj_names := string_to_array(trim(both ';' from p_table), ';');
        FOREACH obj_name IN ARRAY obj_names
        LOOP
            obj_name := trim(obj_name);
            IF obj_name != '' THEN
                if
                    (select tableowner
                    from pg_tables
                    where schemaname = split_part(obj_name, '.',1)
                    and tablename = split_part(obj_name, '.',2)) like '%ppl'
                then
                    perform s_grnplm_vd_rozn_ss_core.f_srv_drop_object_def('',obj_name,'','');
                    RAISE NOTICE 'Dropped table def: %', obj_name;
                else
                    perform s_grnplm_vd_rozn_ss_core.f_srv_drop_object_inv('',obj_name,'','');
                    RAISE NOTICE 'Dropped table: %', obj_name;
                end if;
            END IF;
        END LOOP;
    END IF;

    -- Обработка внешних таблиц

    IF p_ext_table IS NOT NULL AND p_ext_table != '' THEN
        obj_names := string_to_array(trim(both ';' from p_ext_table), ';');
        FOREACH obj_name IN ARRAY obj_names
        LOOP
            obj_name := trim(obj_name);
            IF obj_name != '' THEN
                if
                (select tableowner
                from pg_tables
                where schemaname = split_part(obj_name, '.',1)
                and tablename = split_part(obj_name, '.',2))  like '%ppl'
                then
                    perform s_grnplm_vd_rozn_ss_core.f_srv_drop_object_def('','',obj_name,'');
                    RAISE NOTICE 'Dropped ext table def: %', obj_name;
                else
                    perform s_grnplm_vd_rozn_ss_core.f_srv_drop_object_inv('','',obj_name,'');
                    RAISE NOTICE 'Dropped ext table: %', obj_name;
                end if;
            END IF;
        END LOOP;
    END IF;

    -- Обработка представлений
    IF p_view IS NOT NULL AND p_view != '' THEN
        obj_names := string_to_array(trim(both ';' from p_view), ';');
        FOREACH obj_name IN ARRAY obj_names
        LOOP
            obj_name := trim(obj_name);
            IF obj_name != '' THEN
                if
                (select viewowner from pg_views
                where schemaname = split_part(obj_name, '.',1)
                and viewname = split_part(obj_name, '.',2)) like '%ppl'
                then
                    perform s_grnplm_vd_rozn_ss_core.f_srv_drop_object_def('','','',obj_name);
                    RAISE NOTICE 'Dropped view def: %', obj_name;
                else
                    perform s_grnplm_vd_rozn_ss_core.f_srv_drop_object_inv('','','',obj_name);
                    RAISE NOTICE 'Dropped view : %', obj_name;
                end if;
            END IF;
        END LOOP;
    END IF;
    RAISE NOTICE 'Drop objects completed successfully';
    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
    l_log,
    'Completed drop objects',
    'SUCCESS');
    l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
    return true;

    exception when others then
    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_error(l_log, SQLSTATE, SQLERRM);
    l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
    return false;

END;
$$
EXECUTE ON ANY;


-- source: greenplum/scripts/stg/functions/f_srv_save_log_source_stat.sql
-- object: s_grnplm_vd_rozn_ss_stg.f_srv_save_log_source_stat (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_stg.f_srv_save_log_source_stat(p_func_name character varying, p_sub_name character varying, p_is_ready_status boolean, p_start_dt date, p_end_dt date, p_node character varying, p_running_function character varying, p_schema_name character varying, p_stg_table_name character varying, p_inserted_count bigint DEFAULT 0)
 RETURNS void
 LANGUAGE plpgsql
AS $function$
declare
	v_scenario varchar := '';
  v_ctl_name varchar := '';
  v_attr_type_json jsonb;
  l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;
  l_run_func_name varchar := 'f_srv_save_log_source_stat';
  v_stage_step int := 0;
begin
	  -- Инициализация логирования
  l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(l_run_func_name);
  -- Запись старта
	v_stage_step := v_stage_step + 1;
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
      l_log,
      format('Processing of statistic creating of running function: %s', p_running_function),
      format('STEP-%s: START', v_stage_step)
  );

	-- находим имя сценария по названию функции из таблицы сценариев
  select scenariocd into v_scenario
  from s_grnplm_vd_rozn_ss_stg.etl_bk9scn
  where p_func_name = (select regexp_matches(sql_line, '([^\s\.\(\),;]+)\s*\.\s*([^\s\.\(\),;]+)'))[2];

	raise notice 'Сценарий = %', v_scenario;

	-- находим имя потока по имени сценария из справочника конфигураций proxy витрин
  select ctl_name into v_ctl_name
  from s_grnplm_vd_rozn_ss_stg.ref_ctl_source_params
  where scenariocd = v_scenario;

	raise notice 'CTL поток = %', v_ctl_name;

	-- возвращаем json с атрибутами и типами данных proxy таблицы
	select json_agg(json_build_object(
		'column_name', column_name,
		'data_type', data_type
		)
  ) into v_attr_type_json
	from information_schema.columns
	where table_schema = p_schema_name
	and table_name = p_stg_table_name
	;

  raise notice 'Атрибуты proxy с типами данных: %', v_attr_type_json;

	-- Выполняем вставку данных статистики
  insert into s_grnplm_vd_rozn_ss_stg.log_source_stat (
	  scenario,
	  ctl_name,
		func_name,
		sub_name,
    stg_table_name,
    start_dt,
	  end_dt,
		inserted_count,
	  node,
	  is_ready_status,
    attr_type_json
  )
  values (
    v_scenario,
    v_ctl_name,
    p_func_name ,
    p_sub_name ,
    p_schema_name||'.'||p_stg_table_name, -- передаем имя сразу со схемой
    p_start_dt ,
    p_end_dt,
    p_inserted_count,
    p_node,
    p_is_ready_status,
    v_attr_type_json
  );

	-- Краткая информация о выполнении стадии
	v_stage_step := v_stage_step + 1;
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
      l_log,
      format('Upload into statistic: scenario: %s, ctl: %s, func: %s, ins_count: %s, status: %s',
        v_scenario, v_ctl_name, p_func_name, p_inserted_count, p_is_ready_status),
      format('STEP-%s: INFO', v_stage_step)
  );

	-- выполняем вставку строки в таблицу мониторинга, по которой далее будут выполняться апдейты значений функциями проверок dq
	insert into s_grnplm_vd_rozn_ss_core.t_dq_monitoring (
		  scenario,
		  ctl_name,
		  func_name,
		  sub_name,
		  start_ctl,
		  end_ctl,
		  is_success
		)
		values (
		  v_scenario,
		  v_ctl_name,
		  p_func_name ,
		  p_sub_name ,
		  p_start_dt ,
		  p_end_dt,
			p_is_ready_status
    );

  -- Логирование вставки строки в таблицу мониторинга
  v_stage_step := v_stage_step + 1;
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
      l_log,
      format('Upload into monitoring: scenario: %s, ctl: %s, func: %s, status: %s',
        v_scenario, v_ctl_name, p_func_name, p_is_ready_status),
      format('STEP-%s: INFO', v_stage_step)
  );

  -- Логирование успешного завершения
  v_stage_step := v_stage_step + 1;
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(
    l_log,
    format('Statistic for a function ''%s'' was uploaded into ''log_source_stat'' on a date: ''%s''',
      p_running_function,  (clock_timestamp() at time zone 'msk')::timestamp(3)),
    format('STEP-%s: SUCCESS', v_stage_step)
    );
  l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

  exception
  when others then
    v_stage_step := 99;
    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_error(
        l_log,
        SQLSTATE,
        format('STEP-%s: ERROR: %s', v_stage_step, SQLERRM)
    );
    l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

end;
$function$;



-- source: greenplum/scripts/core/functions/proc_analyzer.sql
-- object: s_grnplm_vd_rozn_ss_core.proc_analyzer (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.proc_analyzer(p_schema_name text, p_table_name text, p_partition_column text, p_partition_type text, p_start_date date, p_end_date date, p_interval interval, p_list_definitions _text)
       RETURNS bool
       LANGUAGE plpgsql
       SECURITY DEFINER
       VOLATILE
AS $$
      
      
      
      
 
     
 
     
 
     
 
 
 
 
 
 
DECLARE
 
 
 
-- === ПЕРЕМЕННЫЕ ЛОГИРОВАНИЯ ===
 
 
 
l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;
 
 
 
v_stat_start_dt timestamp := clock_timestamp();
 
 
 
-- ===========================================
 
 
 
 
 
 
 
v_is_partitioned BOOLEAN;
 
 
 
v_existing_part_type TEXT;
 
 
 
 
 
-- Переменные для проверки интервала
 
 
 
v_check_start_date date;
 
 
 
v_check_end_date date;
 
 
 
 
 
v_min_partition_date date;
 
 
 
v_max_partition_date date;
 
 
 
v_partition_values text[];
 
 
 
v_clean_values text[];
 
 
 
v_all_values_exist boolean :=
 
true;
 
 
 
v_current_value text;
 
 
 
v_existing_value text;
 
 
 
v_raw_value text;
 
    proc text := 'proc_analyzer';
 
 
 
begin
 
 
 
-- === ИНИЦИАЛИЗАЦИЯ ЛОГА ===
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(
   proc,
   coalesce(
   s_grnplm_vd_rozn_ss_core.srv_get_parameter_value('prep_hashtag', 'run_id')::bigint,
   nextval('s_grnplm_vd_rozn_ss_core.sq_procedure_run_id'::regclass)::bigint
   )::bigint
   );
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
 
 
 
format('START: Schema=%s, Table=%s, Col=%s, Type=%s', p_schema_name, p_table_name, p_partition_column, p_partition_type),
 
 
 
'START');
 
 
 
-- =======================================
 
 
 
 
 
 
 
RAISE NOTICE '[PREVIEW] Начало проверки таблицы %.%', p_schema_name, p_table_name;
 
 
 
 
 
-- 1. Проверка существования таблицы
 
 
 
IF
 
NOT EXISTS (
 
 
 
SELECT
 
1 FROM pg_tables
 
 
 
WHERE tablename = p_table_name
 
AND schemaname = p_schema_name
 
 
 
) then
 
 
 
RAISE NOTICE '[PREVIEW] Таблица "%.%" не существует', p_schema_name, p_table_name;
 
 
 
 
 
-- [LOGGING]
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
 
'Таблица не найдена -> FALSE', 'SUCCESS');
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
 
 
 
 
 
 
-- [/LOGGING]
 
 
 
 
 
 
 
return
 
false;
 
 
 
END
 
IF;
 
 
 
 
 
-- 2. Проверка существования колонки
 
 
 
IF
 
NOT EXISTS (
 
 
 
SELECT
 
1 FROM information_schema.columns
 
 
 
WHERE
 
table_name = p_table_name AND table_schema = p_schema_name
 
and
 
column_name = p_partition_column
 
 
 
) THEN
 
 
 
RAISE NOTICE '[PREVIEW] Колонка "%" в таблице "%.%" не существует', p_partition_column, p_schema_name, p_table_name;
 
 
 
 
 
-- [LOGGING]
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
 
'Колонка не найдена -> FALSE', 'SUCCESS');
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
 
 
 
 
 
 
 
-- [/LOGGING]
 
 
 
 
 
 
 
RETURN
 
FALSE;
 
 
 
END
 
IF;
 
 
 
 
 
-- 3. Проверка статуса партиционирования
 
 
 
SELECT
 
EXISTS (
 
 
 
SELECT
 
1 FROM pg_partitions
 
 
 
WHERE schemaname = p_schema_name
 
AND tablename = p_table_name
 
 
 
) INTO v_is_partitioned;
 
 
 
 
 
IF
 
NOT v_is_partitioned THEN
 
 
 
RAISE NOTICE '[PREVIEW] Таблица не партиционирована. Возвращаем true.';
 
 
 
 
 
-- [LOGGING]
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
 
'Таблица не партиционирована -> TRUE',
 
'SUCCESS');
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
 
 
 
 
 
 
 
-- [/LOGGING]
 
 
 
 
 
 
 
RETURN
 
TRUE;
 
 
 
END
 
IF;
 
 
-- 3.1. Проверка 9999-12-31
 
 
 
if p_end_date = '9999-12-31' THEN
 
 
 
RAISE NOTICE '[PREVIEW] Партиция за 9999-12-31';
 
 
 
 
 
-- [LOGGING]
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
 
'Партиция за 9999-12-31 -> TRUE', 'SUCCESS');
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
 
 
 
 
 
 
 
-- [/LOGGING]
 
 
 
 
 
 
 
RETURN
 
TRUE;
 
 
 
END
 
IF;
 
 
-- 4. Проверка соответствия типа (RANGE vs LIST)
 
 
 
SELECT
 
lower(partitiontype) INTO v_existing_part_type
 
 
 
FROM pg_partitions
 
 
 
WHERE schemaname = p_schema_name
 
AND tablename = p_table_name
 
 
 
LIMIT
 
1;
 
 
 
 
 
IF v_existing_part_type
 
IS DISTINCT
 
FROM lower(p_partition_type)
 
THEN
 
 
 
RAISE NOTICE '[PREVIEW] ОШИБКА ТИПОВ: В базе %, в запросе %. Смена типа запрещена. Пропускаем.',
 
 
 
upper(v_existing_part_type),
 
upper(p_partition_type);
 
 
 
 
 
-- [LOGGING]
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
 
'Несоответствие типов -> FALSE', 'SUCCESS');
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
 
 
 
 
 
 
-- [/LOGGING]
 
 
 
 
 
 
 
RETURN
 
FALSE;
 
 
 
END
 
IF;
 
 
 
 
 
-- =========================================================================================
 
 
 
-- ЛОГИКА RANGE
 
 
 
-- =========================================================================================
 
 
 
IF
 
upper(p_partition_type) = 'RANGE'
 
THEN
 
 
 
 
 
-- !!! [НОВЫЙ БЛОК] ПРОВЕРКА СООТВЕТСТВИЯ ИНТЕРВАЛА !!!
 
 
 
-- Берем одну любую НЕ дефолтную партицию, чтобы проверить её длину
 
 
 
SELECT
 
 
 
(regexp_replace(partitionrangestart, '^.*''(\d{4}-\d{2}-\d{2}).*$',
 
'\1'))::date,
 
 
 
(regexp_replace(partitionrangeend, '^.*''(\d{4}-\d{2}-\d{2}).*$',
 
'\1'))::date
 
 
 
INTO v_check_start_date, v_check_end_date
 
 
 
FROM pg_partitions
 
 
 
WHERE schemaname = p_schema_name
 
 
 
AND tablename = p_table_name
 
 
 
AND partitiontype =
 
'range'
 
 
 
AND partitionlevel =
 
0
 
 
 
AND
 
NOT partitionisdefault -- Игнорируем default, у него нет интервала
 
 
 
LIMIT
 
1;
 
 
 
 
 
-- Если нашли хоть одну нормальную партицию, проверяем её длину
 
 
 
--IF v_check_start_date
--
--IS NOT NULL AND v_check_end_date
--
--IS NOT NULL
--
--THEN
--
--
--
---- Логика: Если к старту старой партиции прибавить НОВЫЙ интервал,
--
--
--
---- мы должны получить конец старой партиции. Иначе интервалы разные.
--
--
--
--IF (v_check_start_date + p_interval) <= v_check_end_date
--
--THEN
--
--
--
--RAISE NOTICE '[PREVIEW] ОШИБКА ИНТЕРВАЛА: Текущая разбивка таблицы не соответствует запрошенному интервалу "%". Работа невозможна.', p_interval;
--
--
--
--
--
---- [LOGGING]
--
--
--
--l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
--
--'Несоответствие интервала -> FALSE', 'SUCCESS');
--
--
--
--l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
--
--
--
--
--
--
---- [/LOGGING]
--
--
--
--
--
--
--
--RETURN
--
--FALSE; -- Прерываем работу
--
--
--
--END
--
--IF;
--
--
--
--END
--
--IF;
 
 
 
-- !!! [КОНЕЦ НОВОГО БЛОКА] !!!
 
 
 
 
 
 
 
-- Стандартная проверка границ
 
 
 
SELECT
 
 
 
MIN(
 
 
 
CASE
 
WHEN partitionrangestart IS NOT NULL
 
AND partitionrangestart !=
 
'' THEN
 
 
 
(regexp_replace(partitionrangestart, '^.*(''\d{4}-\d{2}-\d{2}'').*$',
 
'\1'))::date
 
ELSE
 
NULL END),
 
 
 
MAX(
 
 
 
CASE
 
WHEN partitionrangeend IS NOT NULL
 
AND partitionrangeend !=''
and partitionrangeend < '9999-12-31'
THEN
 
 
 
(regexp_replace(partitionrangeend, '^.*(''\d{4}-\d{2}-\d{2}'').*$',
 
'\1'))::date
 
ELSE
 
NULL END)
 
 
 
INTO v_min_partition_date, v_max_partition_date
 
 
 
FROM pg_partitions
 
 
 
WHERE schemaname = p_schema_name
 
AND tablename = p_table_name AND partitiontype =
 
'range'
 
 
 
AND partitionrangestart
 
IS NOT NULL AND partitionrangeend
 
IS NOT NULL;
 
 
 
 
 
RAISE NOTICE '[PREVIEW] RANGE: min=%, max=%, запрос: start=%, end=%',
 
 
 
v_min_partition_date, v_max_partition_date, p_start_date, p_end_date;
 
 
 
 
 
IF (v_min_partition_date
 
IS NOT NULL AND p_start_date <= v_min_partition_date - p_interval::interval)
 
OR
 
 
 
(v_max_partition_date IS NOT NULL
 
AND p_end_date >= v_max_partition_date + p_interval::interval)
 
THEN
 
 
 
RAISE NOTICE '[PREVIEW] Диапазон выходит за границы. Возвращаем true.';
 
 
 
 
 
-- [LOGGING]
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
 
'RANGE выходит за границы -> TRUE', 'SUCCESS');
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
 
 
 
 
 
 
-- [/LOGGING]
 
 
 
 
 
 
 
RETURN
 
TRUE;
 
 
 
END
 
IF;
 
 
 
 
 
-- =========================================================================================
 
 
 
-- ЛОГИКА LIST
 
 
 
-- =========================================================================================
 
 
 
ELSIF upper(p_partition_type) =
 
'LIST' THEN
 
 
 
SELECT
 
ARRAY_AGG(DISTINCT partitionlistvalues)
 
 
 
INTO v_partition_values
 
 
 
FROM pg_partitions
 
 
 
WHERE schemaname = p_schema_name
 
AND tablename = p_table_name AND partitiontype =
 
'list'
 
 
 
AND partitionlistvalues
 
IS NOT NULL;
 
 
 
 
 
RAISE NOTICE '[PREVIEW] LIST: существующие=%, переданные=%',
 
 
 
v_partition_values, p_list_definitions;
 
 
 
 
 
v_clean_values := '{}'::text[];
 
 
 
IF v_partition_values
 
IS NOT NULL THEN
 
 
 
FOREACH v_raw_value IN
 
ARRAY v_partition_values LOOP
 
 
 
v_existing_value := regexp_replace(v_raw_value,
 
'::[a-zA-Z0-9_ ]+', '',
 
'g');
 
 
 
v_existing_value := trim(both
 
'{}'''
 
from v_existing_value);
 
 
 
v_clean_values := array_append(v_clean_values, v_existing_value);
 
 
 
END
 
LOOP;
 
 
 
END
 
IF;
 
 
 
 
 
v_all_values_exist := true;
 
 
 
FOREACH v_current_value IN
 
ARRAY p_list_definitions LOOP
 
 
 
IF
 
NOT (v_current_value = ANY(v_clean_values))
 
THEN
 
 
 
RAISE NOTICE '[PREVIEW] Значение "%" не найдено', v_current_value;
 
 
 
v_all_values_exist := false;
 
 
 
EXIT;
 
 
 
ELSE
 
 
 
RAISE NOTICE '[PREVIEW] Значение "%" уже существует', v_current_value;
 
 
 
END
 
IF;
 
 
 
END
 
LOOP;
 
 
 
 
 
IF v_all_values_exist
 
THEN
 
 
 
RAISE NOTICE '[PREVIEW] Все значения существуют. Возвращаем false.';
 
 
 
 
 
-- [LOGGING]
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
 
'Все значения LIST существуют -> FALSE',
 
'SUCCESS');
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
 
 
 
 
 
 
-- [/LOGGING]
 
 
 
 
 
 
 
RETURN
 
FALSE;
 
 
 
ELSE
 
 
 
RAISE NOTICE '[PREVIEW] Не все значения существуют. Возвращаем true.';
 
 
 
 
 
-- [LOGGING]
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
 
'Найдены новые значения LIST -> TRUE',
 
'SUCCESS');
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
 
 
 
 
 
 
 
-- [/LOGGING]
 
 
 
 
 
 
 
RETURN
 
TRUE;
 
 
 
END
 
IF;
 
 
 
END
 
IF;
 
 
 
 
 
RAISE NOTICE '[PREVIEW] Возвращаем false';
 
 
 
 
 
-- [LOGGING]
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
 
'Изменений не требуется (Default) -> FALSE',
 
'SUCCESS');
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
 
 
 
 
 
 
-- [/LOGGING]
 
 
 
 
 
 
 
RETURN
 
FALSE;
 
 
 
 
 
 
 
EXCEPTION
 
WHEN OTHERS
 
THEN
 
 
 
-- [LOGGING EXCEPTION]
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_error(l_log,
 
SQLSTATE, 'ERROR: ' || SQLERRM);
 
 
 
l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
 
 
 
 
 
 
 
 
 
-- [/LOGGING EXCEPTION]
 
 
 
 
 
 
 
RAISE EXCEPTION
 
'[PREVIEW] Ошибка: %', SQLERRM;
 
 
 
END;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
$$
EXECUTE ON ANY;


-- source: greenplum/scripts/core/functions/proc_dependency_manager.sql
-- object: s_grnplm_vd_rozn_ss_core.proc_dependency_manager (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.proc_dependency_manager(p_operation_mode text, p_schema_name text, p_table_name text)
	RETURNS void
	LANGUAGE plpgsql
	SECURITY DEFINER
	VOLATILE
AS $$
	
	

      

      

      

DECLARE

  -- === ПЕРЕМЕННЫЕ ЛОГИРОВАНИЯ ===

  l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;

  -- ==============================

 

  v_table_oid OID;

  v_dependent_record RECORD;

  v_grant_record RECORD;

  v_direct_dependency_record RECORD;

  v_object_identity TEXT;

  v_object_owner TEXT;

  v_object_ddl TEXT;

  v_object_type TEXT;

  v_view_oid OID;

  v_full_table_name TEXT;

  proc text := 'proc_dependency_manager';

BEGIN

  -- === ИНИЦИАЛИЗАЦИЯ ЛОГА ===

  l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(
   proc,
   coalesce(
   s_grnplm_vd_rozn_ss_core.srv_get_parameter_value('prep_hashtag', 'run_id')::bigint,
   nextval('s_grnplm_vd_rozn_ss_core.sq_procedure_run_id'::regclass)::bigint
   )::bigint
   );

  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,

           format('p_operation_mode=%s, p_schema_name=%s, p_table_name=%s',

                  p_operation_mode, p_schema_name, p_table_name),

           'START');

  -- ==========================

 

  IF upper(p_operation_mode) = 'SAVE' THEN

    RAISE NOTICE '[MANAGE_DEP] [SAVE] Начало сохранения зависимостей для %.%',

      p_schema_name, p_table_name;

 

    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Режим SAVE: Начало', 'INFO');

 

    v_full_table_name := quote_ident(p_schema_name) || '.' || quote_ident(p_table_name);

 

    SELECT c.oid

    INTO v_table_oid

    FROM pg_class c

    JOIN pg_namespace n ON c.relnamespace = n.oid

    WHERE n.nspname = p_schema_name AND c.relname = p_table_name;

 

    IF v_table_oid IS NULL THEN

      RAISE WARNING '[MANAGE_DEP] Таблица %.% не найдена. SAVE пропущена.',

        p_schema_name, p_table_name;

      -- Логируем завершение (даже если ранний выход)

      l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Таблица не найдена, SAVE пропущен', 'SUCCESS');

      l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log); 

      RETURN;

    END IF;

 

    CREATE TABLE IF NOT EXISTS s_grnplm_vd_rozn_ss_core.temp_saved_ddl (

      priority INT,

      object_identity TEXT,

      object_owner TEXT,

      object_ddl TEXT

    );

 

    CREATE TABLE IF NOT EXISTS s_grnplm_vd_rozn_ss_core.temp_saved_grants (

      grant_command TEXT

    );

 

    TRUNCATE s_grnplm_vd_rozn_ss_core.temp_saved_ddl;

    TRUNCATE s_grnplm_vd_rozn_ss_core.temp_saved_grants;

 

    RAISE NOTICE '[MANAGE_DEP] Таблицы DDL и грантов очищены.';

 

    -- 1. СОХРАНЯЕМ ПРАВА САМОЙ ТАБЛИЦЫ (ищет все права КРОМЕ дефолтных)


    RAISE NOTICE '[MANAGE_DEP] Сохранение прав исходной таблицы...';

 

    FOR v_grant_record IN

        SELECT

            CASE WHEN a.grantee = 0 THEN 'PUBLIC'

                 ELSE quote_ident(pg_get_userbyid(a.grantee))

            END as grantee_name,

            a.privilege_type

        FROM pg_class c,

             aclexplode(c.relacl) a

        WHERE c.oid = v_table_oid -- ID самой таблицы

    LOOP

        INSERT INTO s_grnplm_vd_rozn_ss_core.temp_saved_grants

          VALUES (format('GRANT %s ON %s TO %s;',

                  v_grant_record.privilege_type,

                  v_full_table_name,

                  v_grant_record.grantee_name));

 

        RAISE NOTICE '[MANAGE_DEP] [TABLE] Сохранено право: %', format('GRANT %s ON %s TO %s;',

          v_grant_record.privilege_type, v_full_table_name, v_grant_record.grantee_name);

    END LOOP;

 

    -- 2. НАЧИНАЕМ РЕКУРСИВНЫЙ ПОИСК ВСЕХ ВЬЮХ

 

    RAISE NOTICE '[MANAGE_DEP] Рекурсивный поиск зависимостей (VIEWS)...';

 

    FOR v_dependent_record IN

      WITH RECURSIVE dependency_tree AS (

        SELECT

          CASE WHEN d.classid = 'pg_rewrite'::regclass::oid

            THEN (SELECT ev_class FROM pg_rewrite WHERE oid = d.objid)

            ELSE d.objid

          END AS view_oid,

          1 AS depth,

          ARRAY[

            CASE WHEN d.classid = 'pg_rewrite'::regclass::oid

              THEN (SELECT ev_class FROM pg_rewrite WHERE oid = d.objid)

              ELSE d.objid

            END

          ]::oid[] AS path

        FROM pg_depend d

        WHERE d.refobjid = v_table_oid

          AND d.deptype = 'n'

          AND d.classid = 'pg_rewrite'::regclass::oid

 

        UNION ALL

 

        SELECT

          CASE WHEN d.classid = 'pg_rewrite'::regclass::oid

            THEN (SELECT ev_class FROM pg_rewrite WHERE oid = d.objid)

            ELSE d.objid

          END AS view_oid,

          dt.depth + 1 AS depth,

          path || CASE WHEN d.classid = 'pg_rewrite'::regclass::oid

            THEN (SELECT ev_class FROM pg_rewrite WHERE oid = d.objid)

            ELSE d.objid

          END AS path

        FROM pg_depend d

        JOIN dependency_tree dt ON d.refobjid = dt.view_oid

        WHERE d.deptype = 'n'

          AND d.classid = 'pg_rewrite'::regclass::oid

          AND NOT (CASE WHEN d.classid = 'pg_rewrite'::regclass::oid

            THEN (SELECT ev_class FROM pg_rewrite WHERE oid = d.objid)

            ELSE d.objid

          END = ANY(dt.path))

      )

 

      -- 3. НАШЛИ ВСЕ ВЬЮ, ТЕПЕРЬ СОХРАНЯЕМ ИХ ДДЛ И ПРАВА НА ЭТИ ВЬЮ

 

      SELECT view_oid, MIN(depth) AS depth

      FROM dependency_tree

      GROUP BY view_oid

      ORDER BY depth ASC

    LOOP

      v_view_oid := v_dependent_record.view_oid;

 

      SELECT

        quote_ident(n.nspname) || '.' || quote_ident(c.relname),

        pg_get_userbyid(c.relowner),

        'CREATE OR REPLACE VIEW ' || quote_ident(n.nspname) || '.' ||

          quote_ident(c.relname) || ' AS ' || pg_get_viewdef(c.oid),

        'VIEW'

      INTO v_object_identity, v_object_owner, v_object_ddl, v_object_type

      FROM pg_class c

      JOIN pg_namespace n ON c.relnamespace = n.oid

      WHERE c.oid = v_view_oid;

 

      IF v_object_identity IS NULL THEN

        RAISE WARNING '[MANAGE_DEP] Не удалось получить info о view OID: %', v_view_oid;

        CONTINUE;

      END IF;

 

      INSERT INTO s_grnplm_vd_rozn_ss_core.temp_saved_ddl

        VALUES (v_dependent_record.depth, v_object_identity, v_object_owner, v_object_ddl);

 

      RAISE NOTICE '[MANAGE_DEP] Сохранен DDL (глубина %): %',

        v_dependent_record.depth, v_object_identity;

 

      -- 4. СОХРАНЯЕМ ПРАВА ВЬЮХИ

      FOR v_grant_record IN

        SELECT

            CASE WHEN a.grantee = 0 THEN 'PUBLIC'

                 ELSE quote_ident(pg_get_userbyid(a.grantee))

            END as grantee_name,

            a.privilege_type

        FROM pg_class c,

             aclexplode(c.relacl) a

        WHERE c.oid = v_view_oid

      LOOP

        INSERT INTO s_grnplm_vd_rozn_ss_core.temp_saved_grants

          VALUES (format('GRANT %s ON %s TO %s;',

                  v_grant_record.privilege_type,

                  v_object_identity,

                  v_grant_record.grantee_name));

 

        RAISE NOTICE '[MANAGE_DEP] [VIEW] Сохранено право: %', format('GRANT %s ON %s TO %s;',

          v_grant_record.privilege_type, v_object_identity, v_grant_record.grantee_name);

      END LOOP;

 

    END LOOP;

 

    RAISE NOTICE '[MANAGE_DEP] Удаление зависимых объектов...';

 

    FOR v_direct_dependency_record IN

      SELECT

        CASE WHEN d.classid = 'pg_rewrite'::regclass::oid

          THEN (SELECT ev_class FROM pg_rewrite WHERE oid = d.objid)

          ELSE d.objid

        END as view_oid

      FROM pg_depend d

      WHERE d.refobjid = v_table_oid

        AND d.deptype = 'n'

        AND d.classid = 'pg_rewrite'::regclass::oid

    LOOP

      SELECT quote_ident(n.nspname) || '.' || quote_ident(c.relname)

      INTO v_object_identity

      FROM pg_class c

      JOIN pg_namespace n ON c.relnamespace = n.oid

      WHERE c.oid = v_direct_dependency_record.view_oid;

 

      IF v_object_identity IS NOT NULL THEN

        EXECUTE 'DROP VIEW IF EXISTS ' || v_object_identity || ' CASCADE;';

        RAISE NOTICE '[MANAGE_DEP] Удален объект: %', v_object_identity;

      END IF;

    END LOOP;

 

    RAISE NOTICE '[MANAGE_DEP] [SAVE] Завершено.';

    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Режим SAVE: Завершено успешно', 'INFO');
   
   

 

  ELSIF upper(p_operation_mode) = 'RESTORE' THEN

    RAISE NOTICE '[MANAGE_DEP] [RESTORE] Начало восстановления зависимостей...';

    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Режим RESTORE: Начало', 'INFO');

 

    RAISE NOTICE '[MANAGE_DEP] Восстановление объектов (VIEWS)...';

    FOR v_dependent_record IN

      SELECT * FROM s_grnplm_vd_rozn_ss_core.temp_saved_ddl

      ORDER BY priority ASC

    LOOP

      BEGIN

        EXECUTE v_dependent_record.object_ddl;

        RAISE NOTICE '[MANAGE_DEP] Создан объект: % c владельцем: %', v_dependent_record.object_identity,  v_dependent_record.object_owner;

   --     EXECUTE format('ALTER VIEW %s OWNER TO %I;', v_dependent_record.object_identity, v_dependent_record.object_owner);

      EXCEPTION WHEN OTHERS THEN

        RAISE WARNING '[MANAGE_DEP] Ошибка восстановления view %: %', v_dependent_record.object_identity, SQLERRM;

        l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, format('WARNING: Ошибка восстановления view %s: %s', v_dependent_record.object_identity, SQLERRM), 'INFO');

      END;

    END LOOP;

 

    RAISE NOTICE '[MANAGE_DEP] Восстановление прав доступа (TABLE + VIEWS)...';

    FOR v_grant_record IN SELECT * FROM s_grnplm_vd_rozn_ss_core.temp_saved_grants LOOP

      BEGIN

        EXECUTE v_grant_record.grant_command;

        RAISE NOTICE '[MANAGE_DEP] Восстановлено право: %', v_grant_record.grant_command;

      EXCEPTION WHEN OTHERS THEN

        RAISE WARNING '[MANAGE_DEP] Ошибка восстановления прав: %', SQLERRM;

        l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, format('WARNING: Ошибка восстановления прав: %s', SQLERRM), 'INFO');

      END;

    END LOOP;

            -- УДАЛЯЕМ ТАБЛИЦЫ ИЗ МЕНЕДЖЕРА ЗАВИСИМОСТЕЙ

        Drop table s_grnplm_vd_rozn_ss_core.temp_saved_ddl cascade;

        RAISE NOTICE '[ORCHESTRATOR] Таблица s_grnplm_vd_rozn_ss_core.temp_saved_ddl была удалена';

        drop table  s_grnplm_vd_rozn_ss_core.temp_saved_grants cascade;

        RAISE NOTICE '[ORCHESTRATOR] Таблица s_grnplm_vd_rozn_ss_core.temp_saved_grants была удалена';

    RAISE NOTICE '[MANAGE_DEP] [RESTORE] Завершено.';

    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Режим RESTORE: Завершено успешно', 'INFO');

 

  ELSE

    RAISE EXCEPTION '[MANAGE_DEP] Неизвестный режим: %. Допустимые: ''SAVE'', ''RESTORE''',

      p_operation_mode;

  END IF;

  -- === ЛОГИРОВАНИЕ УСПЕШНОГО ЗАВЕРШЕНИЯ ===

  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Dependency management completed successfully', 'SUCCESS');

  l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

  -- =======================================

EXCEPTION WHEN OTHERS THEN

  -- === ЛОГИРОВАНИЕ ОШИБОК ===

  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_error(l_log, SQLSTATE, 'ERROR: ' || SQLERRM);

  l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

  -- ==========================

  RAISE EXCEPTION '[MANAGE_DEP] Ошибка: %', SQLERRM;

END;

 

 

 



$$
EXECUTE ON ANY;


-- source: greenplum/scripts/core/functions/proc_dependency_manager_inv.sql
-- object: s_grnplm_vd_rozn_ss_core.proc_dependency_manager_inv (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.proc_dependency_manager_inv(p_operation_mode text, p_schema_name text, p_table_name text)
	RETURNS void
	LANGUAGE plpgsql
	VOLATILE
AS $$
	
	

      

      

      

DECLARE

  -- === ПЕРЕМЕННЫЕ ЛОГИРОВАНИЯ ===

  l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;

  -- ==============================

 

  v_table_oid OID;
  

  v_dependent_record RECORD;

  v_grant_record RECORD;

  v_direct_dependency_record RECORD;

  v_object_identity TEXT;

  v_object_owner TEXT;

  v_object_ddl TEXT;

  v_object_type TEXT;

  v_view_oid OID;

  v_full_table_name TEXT;

    proc text := 'proc_dependency_manager_inv';

BEGIN

  -- === ИНИЦИАЛИЗАЦИЯ ЛОГА ===

l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(
   proc,
   coalesce(
   s_grnplm_vd_rozn_ss_core.srv_get_parameter_value('prep_hashtag', 'run_id')::bigint,
   nextval('s_grnplm_vd_rozn_ss_core.sq_procedure_run_id'::regclass)::bigint
   )::bigint
   );

  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,

           format('p_operation_mode=%s, p_schema_name=%s, p_table_name=%s',

                  p_operation_mode, p_schema_name, p_table_name),

           'START');

  -- ==========================

 

  IF upper(p_operation_mode) = 'SAVE' THEN

    RAISE NOTICE '[MANAGE_DEP] [SAVE] Начало сохранения зависимостей для %.%',

      p_schema_name, p_table_name;

 

    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Режим SAVE: Начало', 'INFO');

 

    v_full_table_name := quote_ident(p_schema_name) || '.' || quote_ident(p_table_name);

 

    SELECT c.oid

    INTO v_table_oid

    FROM pg_class c

    JOIN pg_namespace n ON c.relnamespace = n.oid

    WHERE n.nspname = p_schema_name AND c.relname = p_table_name;

 

    IF v_table_oid IS NULL THEN

      RAISE WARNING '[MANAGE_DEP] Таблица %.% не найдена. SAVE пропущена.',

        p_schema_name, p_table_name;

 

      -- Логируем завершение (даже если ранний выход)

      l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Таблица не найдена, SAVE пропущен', 'SUCCESS');

      l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

 

      RETURN;

    END IF;

 

    CREATE TABLE IF NOT EXISTS s_grnplm_vd_rozn_ss_core.temp_saved_ddl (

      priority INT,

      object_identity TEXT,

      object_owner TEXT,

      object_ddl TEXT

    );

 

    CREATE TABLE IF NOT EXISTS s_grnplm_vd_rozn_ss_core.temp_saved_grants (

      grant_command TEXT

    );

 

    TRUNCATE s_grnplm_vd_rozn_ss_core.temp_saved_ddl;

    TRUNCATE s_grnplm_vd_rozn_ss_core.temp_saved_grants;

 

    RAISE NOTICE '[MANAGE_DEP] Таблицы DDL и грантов очищены.';

 

    -- 1. СОХРАНЯЕМ ПРАВА САМОЙ ТАБЛИЦЫ (ищет все права КРОМЕ дефолтных)

 

    RAISE NOTICE '[MANAGE_DEP] Сохранение прав исходной таблицы...';

 

    FOR v_grant_record IN

        SELECT

            CASE WHEN a.grantee = 0 THEN 'PUBLIC'

                 ELSE quote_ident(pg_get_userbyid(a.grantee))

            END as grantee_name,

            a.privilege_type

        FROM pg_class c,

             aclexplode(c.relacl) a

        WHERE c.oid = v_table_oid -- ID самой таблицы

    LOOP

        INSERT INTO s_grnplm_vd_rozn_ss_core.temp_saved_grants

          VALUES (format('GRANT %s ON %s TO %s;',

                  v_grant_record.privilege_type,

                  v_full_table_name,

                  v_grant_record.grantee_name));

 

        RAISE NOTICE '[MANAGE_DEP] [TABLE] Сохранено право: %', format('GRANT %s ON %s TO %s;',

          v_grant_record.privilege_type, v_full_table_name, v_grant_record.grantee_name);

    END LOOP;

 

    -- 2. НАЧИНАЕМ РЕКУРСИВНЫЙ ПОИСК ВСЕХ ВЬЮХ

 

    RAISE NOTICE '[MANAGE_DEP] Рекурсивный поиск зависимостей (VIEWS)...';

 

    FOR v_dependent_record IN

      WITH RECURSIVE dependency_tree AS (

        SELECT

          CASE WHEN d.classid = 'pg_rewrite'::regclass::oid

            THEN (SELECT ev_class FROM pg_rewrite WHERE oid = d.objid)

            ELSE d.objid

          END AS view_oid,

          1 AS depth,

          ARRAY[

            CASE WHEN d.classid = 'pg_rewrite'::regclass::oid

              THEN (SELECT ev_class FROM pg_rewrite WHERE oid = d.objid)

              ELSE d.objid

            END

          ]::oid[] AS path

        FROM pg_depend d

        WHERE d.refobjid = v_table_oid

          AND d.deptype = 'n'

          AND d.classid = 'pg_rewrite'::regclass::oid

 

        UNION ALL

 

        SELECT

          CASE WHEN d.classid = 'pg_rewrite'::regclass::oid

            THEN (SELECT ev_class FROM pg_rewrite WHERE oid = d.objid)

            ELSE d.objid

          END AS view_oid,

          dt.depth + 1 AS depth,

          path || CASE WHEN d.classid = 'pg_rewrite'::regclass::oid

            THEN (SELECT ev_class FROM pg_rewrite WHERE oid = d.objid)

            ELSE d.objid

          END AS path

        FROM pg_depend d

        JOIN dependency_tree dt ON d.refobjid = dt.view_oid

        WHERE d.deptype = 'n'

          AND d.classid = 'pg_rewrite'::regclass::oid

          AND NOT (CASE WHEN d.classid = 'pg_rewrite'::regclass::oid

            THEN (SELECT ev_class FROM pg_rewrite WHERE oid = d.objid)

            ELSE d.objid

          END = ANY(dt.path))

      )

 

      -- 3. НАШЛИ ВСЕ ВЬЮ, ТЕПЕРЬ СОХРАНЯЕМ ИХ ДДЛ И ПРАВА НА ЭТИ ВЬЮ

 

      SELECT view_oid, MIN(depth) AS depth

      FROM dependency_tree

      GROUP BY view_oid

      ORDER BY depth ASC

    LOOP

      v_view_oid := v_dependent_record.view_oid;

 

      SELECT

        quote_ident(n.nspname) || '.' || quote_ident(c.relname),

        pg_get_userbyid(c.relowner),

        'CREATE OR REPLACE VIEW ' || quote_ident(n.nspname) || '.' ||

          quote_ident(c.relname) || ' AS ' || pg_get_viewdef(c.oid),

        'VIEW'

      INTO v_object_identity, v_object_owner, v_object_ddl, v_object_type

      FROM pg_class c

      JOIN pg_namespace n ON c.relnamespace = n.oid

      WHERE c.oid = v_view_oid;

 

      IF v_object_identity IS NULL THEN

        RAISE WARNING '[MANAGE_DEP] Не удалось получить info о view OID: %', v_view_oid;

        CONTINUE;

      END IF;

 

      INSERT INTO s_grnplm_vd_rozn_ss_core.temp_saved_ddl

        VALUES (v_dependent_record.depth, v_object_identity, v_object_owner, v_object_ddl);

 

      RAISE NOTICE '[MANAGE_DEP] Сохранен DDL (глубина %): %',

        v_dependent_record.depth, v_object_identity;

 

      -- 4. СОХРАНЯЕМ ПРАВА ВЬЮХИ

      FOR v_grant_record IN

        SELECT

            CASE WHEN a.grantee = 0 THEN 'PUBLIC'

                 ELSE quote_ident(pg_get_userbyid(a.grantee))

            END as grantee_name,

            a.privilege_type

        FROM pg_class c,

             aclexplode(c.relacl) a

        WHERE c.oid = v_view_oid

      LOOP

        INSERT INTO s_grnplm_vd_rozn_ss_core.temp_saved_grants

          VALUES (format('GRANT %s ON %s TO %s;',

                  v_grant_record.privilege_type,

                  v_object_identity,

                  v_grant_record.grantee_name));

 

        RAISE NOTICE '[MANAGE_DEP] [VIEW] Сохранено право: %', format('GRANT %s ON %s TO %s;',

          v_grant_record.privilege_type, v_object_identity, v_grant_record.grantee_name);

      END LOOP;

 

    END LOOP;

 

    RAISE NOTICE '[MANAGE_DEP] Удаление зависимых объектов...';

 

    FOR v_direct_dependency_record IN

      SELECT

        CASE WHEN d.classid = 'pg_rewrite'::regclass::oid

          THEN (SELECT ev_class FROM pg_rewrite WHERE oid = d.objid)

          ELSE d.objid

        END as view_oid

      FROM pg_depend d

      WHERE d.refobjid = v_table_oid

        AND d.deptype = 'n'

        AND d.classid = 'pg_rewrite'::regclass::oid

    LOOP

      SELECT quote_ident(n.nspname) || '.' || quote_ident(c.relname)

      INTO v_object_identity

      FROM pg_class c

      JOIN pg_namespace n ON c.relnamespace = n.oid

      WHERE c.oid = v_direct_dependency_record.view_oid;

 

      IF v_object_identity IS NOT NULL THEN

        EXECUTE 'DROP VIEW IF EXISTS ' || v_object_identity || ' CASCADE;';

        RAISE NOTICE '[MANAGE_DEP] Удален объект: %', v_object_identity;

      END IF;

    END LOOP;

 

    RAISE NOTICE '[MANAGE_DEP] [SAVE] Завершено.';

    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Режим SAVE: Завершено успешно', 'INFO');

 

  ELSIF upper(p_operation_mode) = 'RESTORE' THEN

    RAISE NOTICE '[MANAGE_DEP] [RESTORE] Начало восстановления зависимостей...';

    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Режим RESTORE: Начало', 'INFO');

 

    RAISE NOTICE '[MANAGE_DEP] Восстановление объектов (VIEWS)...';

    FOR v_dependent_record IN

      SELECT * FROM s_grnplm_vd_rozn_ss_core.temp_saved_ddl

      ORDER BY priority ASC

    LOOP

      BEGIN

        EXECUTE v_dependent_record.object_ddl;

        RAISE NOTICE '[MANAGE_DEP] Создан объект: % c владельцем: %', v_dependent_record.object_identity,  v_dependent_record.object_owner;

   --     EXECUTE format('ALTER VIEW %s OWNER TO %I;', v_dependent_record.object_identity, v_dependent_record.object_owner);

      EXCEPTION WHEN OTHERS THEN

        RAISE WARNING '[MANAGE_DEP] Ошибка восстановления view %: %', v_dependent_record.object_identity, SQLERRM;

        l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, format('WARNING: Ошибка восстановления view %s: %s', v_dependent_record.object_identity, SQLERRM), 'INFO');

      END;

    END LOOP;

 

    RAISE NOTICE '[MANAGE_DEP] Восстановление прав доступа (TABLE + VIEWS)...';

    FOR v_grant_record IN SELECT * FROM s_grnplm_vd_rozn_ss_core.temp_saved_grants LOOP

      BEGIN

        EXECUTE v_grant_record.grant_command;

        RAISE NOTICE '[MANAGE_DEP] Восстановлено право: %', v_grant_record.grant_command;

      EXCEPTION WHEN OTHERS THEN

        RAISE WARNING '[MANAGE_DEP] Ошибка восстановления прав: %', SQLERRM;

        l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, format('WARNING: Ошибка восстановления прав: %s', SQLERRM), 'INFO');

      END;

    END LOOP;

            -- УДАЛЯЕМ ТАБЛИЦЫ ИЗ МЕНЕДЖЕРА ЗАВИСИМОСТЕЙ

        Drop table s_grnplm_vd_rozn_ss_core.temp_saved_ddl cascade;

        RAISE NOTICE '[ORCHESTRATOR] Таблица s_grnplm_vd_rozn_ss_core.temp_saved_ddl была удалена';

        drop table  s_grnplm_vd_rozn_ss_core.temp_saved_grants cascade;

        RAISE NOTICE '[ORCHESTRATOR] Таблица s_grnplm_vd_rozn_ss_core.temp_saved_grants была удалена';

    RAISE NOTICE '[MANAGE_DEP] [RESTORE] Завершено.';

    l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Режим RESTORE: Завершено успешно', 'INFO');

 

  ELSE

    RAISE EXCEPTION '[MANAGE_DEP] Неизвестный режим: %. Допустимые: ''SAVE'', ''RESTORE''',

      p_operation_mode;

  END IF;

 

  -- === ЛОГИРОВАНИЕ УСПЕШНОГО ЗАВЕРШЕНИЯ ===

  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Dependency management completed successfully', 'SUCCESS');

  l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);


  -- =======================================

 

EXCEPTION WHEN OTHERS THEN

  -- === ЛОГИРОВАНИЕ ОШИБОК ===

  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_error(l_log, SQLSTATE, 'ERROR: ' || SQLERRM);

  l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

  -- ==========================

  RAISE EXCEPTION '[MANAGE_DEP] Ошибка: %', SQLERRM;

END;

 

 

 



$$
EXECUTE ON ANY;


-- source: greenplum/scripts/core/functions/proc_executor.sql
-- object: s_grnplm_vd_rozn_ss_core.proc_executor (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.proc_executor(
    p_schema_name text,
    p_table_name text,
    p_partition_column text,
    p_partition_type text,
    p_start_date date,
    p_end_date date,
    p_interval interval,
    p_list_definitions _text,
    p_subpartition_column text,
    p_subpartition_type text,
    p_subpartition_start_date date,
    p_subpartition_end_date date,
    p_subpartition_interval interval,
    p_subpartition_list_definitions _text
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
VOLATILE
AS $$
DECLARE
  -- === ПЕРЕМЕННЫЕ ЛОГИРОВАНИЯ ===
  l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;
  v_stat_start_dt timestamp := clock_timestamp();
  -- ==============================
 
  v_full_table_name TEXT := quote_ident(p_schema_name) || '.' || quote_ident(p_table_name);
  v_temp_table_name TEXT := quote_ident(p_table_name || '_part_tmp');
  v_table_owner TEXT;
 
  v_table_exists BOOLEAN;
  v_is_partitioned BOOLEAN;
  v_existing_part_type TEXT;
 
  v_has_default BOOLEAN := FALSE;
  v_default_part_name TEXT;
  v_default_phys_name TEXT;
  v_temp_backup_table TEXT;
 
  v_curr_date DATE;
  v_next_date DATE;
  v_part_name TEXT;
  v_list_val TEXT;
 
  v_sql TEXT;
  v_partition_clause TEXT;
  v_subpartition_clause TEXT := '';
  v_partition_spec TEXT := '';
  v_storage_options TEXT;
  v_with_clause TEXT := '';
  v_check_partition_exists BOOLEAN;
 
  v_existing_partitions RECORD;
  v_first_partition BOOLEAN := TRUE;
  v_range_start TEXT;
  v_range_end TEXT;
 
  proc text := 'proc_executor';
 
BEGIN
  -- === ИНИЦИАЛИЗАЦИЯ ЛОГА ===
  l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(
     proc,
     coalesce(
       s_grnplm_vd_rozn_ss_core.srv_get_parameter_value('prep_hashtag', 'run_id')::bigint,
       nextval('s_grnplm_vd_rozn_ss_core.sq_procedure_run_id'::regclass)::bigint
     )::bigint
  );
 
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
           format('START: Schema=%s, Table=%s, Type=%s', p_schema_name, p_table_name, p_partition_type),
           'START');
  -- ==========================
 
  RAISE NOTICE '[EXECUTER] Старт для %.%', p_schema_name, p_table_name;
 
  SELECT EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = p_schema_name AND tablename = p_table_name) INTO v_table_exists;
 
  IF v_table_exists THEN
     SELECT EXISTS (SELECT 1 FROM pg_partitions WHERE schemaname = p_schema_name AND tablename = p_table_name) INTO v_is_partitioned;
  ELSE
     v_is_partitioned := FALSE;
  END IF;
 
  IF v_is_partitioned THEN
      SELECT lower(partitiontype) INTO v_existing_part_type
      FROM pg_partitions
      WHERE schemaname = p_schema_name AND tablename = p_table_name
      LIMIT 1;
 
      IF v_existing_part_type IS DISTINCT FROM lower(p_partition_type) THEN
          RAISE NOTICE '[EXECUTER] КОНФЛИКТ ТИПОВ: Текущий=%, Запрашиваемый=%. Переход в режим FULL REWRITE.', v_existing_part_type, p_partition_type;
 
          l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
               format('INFO: Конфликт типов. Переход в режим FULL REWRITE. Existing=%s, Requested=%s', v_existing_part_type, p_partition_type),
               'INFO');
 
          v_is_partitioned := FALSE;
      END IF;
  END IF;
 
  ---------------------------------------------------------------------------
  -- ВЕТКА 1: ОБСЛУЖИВАНИЕ (ALTER TABLE)
  ---------------------------------------------------------------------------
  IF v_table_exists AND v_is_partitioned THEN
      RAISE NOTICE '[EXECUTER] Таблица существует и партиционирована корректно. Режим UPDATE (ALTER TABLE).';
      l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'INFO: Режим UPDATE (ALTER TABLE)', 'INFO');
 
      SELECT partitionname, partitiontablename INTO v_default_part_name, v_default_phys_name
      FROM pg_partitions
      WHERE schemaname = p_schema_name AND tablename = p_table_name AND partitionisdefault = 't'
      LIMIT 1;
 
      IF v_default_part_name IS NOT NULL THEN
          v_has_default := TRUE;
      END IF;
 
      -- А) RANGE
      IF upper(p_partition_type) = 'RANGE' THEN
 
        -- Спец. кейс для 9999-12-31 в ALTER
        IF p_end_date = '9999-12-31' THEN
            v_part_name := 'p_' || to_char(p_start_date, 'YYYYMMDD');
            RAISE NOTICE '[EXECUTER] мы зашли в блок с инфинити (ALTER)';
 
            SELECT EXISTS (
                SELECT 1 FROM pg_partitions
                WHERE schemaname = p_schema_name
                  AND tablename = p_table_name
                  AND (partitionname = v_part_name OR partitionrangestart LIKE '%' || p_start_date::text || '%')
            ) INTO v_check_partition_exists;
 
            IF NOT v_check_partition_exists THEN
                IF v_has_default THEN
                    RAISE NOTICE '[EXECUTER] SPLIT DEFAULT (RANGE) для периода % - %', p_start_date, p_end_date;
                    v_sql := format('ALTER TABLE %s SPLIT DEFAULT PARTITION START(%L::date) END(%L::date) INCLUSIVE INTO (PARTITION %I, PARTITION %I)',
                                    v_full_table_name, p_start_date, p_end_date, v_part_name, v_default_part_name);
                ELSE
                    RAISE NOTICE '[EXECUTER] ADD PARTITION (RANGE) для периода % - %', p_start_date, p_end_date;
                    v_sql := format('ALTER TABLE %s ADD PARTITION %I START(%L::date) END(%L::date) INCLUSIVE',
                                    v_full_table_name, v_part_name, p_start_date, p_end_date);
                END IF;
                EXECUTE v_sql;
            ELSE
                RAISE NOTICE '[EXECUTER] Партиция % уже существует, пропускаем.', v_part_name;
            END IF;
 
        -- Обычный кейс (человеческие даты)
        ELSE
            v_curr_date := p_start_date;
            WHILE v_curr_date < p_end_date LOOP
                v_next_date := v_curr_date + p_interval;
                v_part_name := 'p_' || to_char(v_curr_date, 'YYYYMMDD');
 
                SELECT EXISTS (
                    SELECT 1 FROM pg_partitions
                    WHERE schemaname = p_schema_name
                      AND tablename = p_table_name
                      AND (partitionname = v_part_name OR partitionrangestart LIKE '%' || v_curr_date::text || '%')
                ) INTO v_check_partition_exists;
 
                IF NOT v_check_partition_exists THEN
                    IF v_has_default THEN
                        RAISE NOTICE '[EXECUTER] SPLIT DEFAULT (RANGE) для периода % - %', v_curr_date, v_next_date;
                        v_sql := format('ALTER TABLE %s SPLIT DEFAULT PARTITION START(%L::date) END(%L::date) INTO (PARTITION %I, PARTITION %I)',
                                        v_full_table_name, v_curr_date, v_next_date, v_part_name, v_default_part_name);
                    ELSE
                        RAISE NOTICE '[EXECUTER] ADD PARTITION (RANGE) для периода % - %', v_curr_date, v_next_date;
                        v_sql := format('ALTER TABLE %s ADD PARTITION %I START(%L::date) END(%L::date)',
                                        v_full_table_name, v_part_name, v_curr_date, v_next_date);
                    END IF;
                    EXECUTE v_sql;
                ELSE
                    RAISE NOTICE '[EXECUTER] Партиция % уже существует, пропускаем.', v_part_name;
                END IF;
                v_curr_date := v_next_date;
            END LOOP;
        END IF;
 
      -- Б) LIST
      ELSIF upper(p_partition_type) = 'LIST' THEN
          FOREACH v_list_val IN ARRAY p_list_definitions LOOP
              v_part_name := 'p_' || lower(regexp_replace(v_list_val, '[^a-zA-Z0-9_]', '', 'g'));
              SELECT EXISTS (
                  SELECT 1 FROM pg_partitions
                  WHERE schemaname = p_schema_name
                    AND tablename = p_table_name
                    AND partitionlistvalues LIKE '%' || v_list_val || '%'
              ) INTO v_check_partition_exists;
 
              IF NOT v_check_partition_exists THEN
                  IF v_has_default THEN
                      RAISE NOTICE '[EXECUTER] Эмуляция SPLIT для LIST (GP 6 limitation) для значения %', v_list_val;
 
                      v_temp_backup_table := quote_ident(p_table_name || '_def_bak_' || floor(random()*10000)::text);
                      RAISE NOTICE '[EXECUTER] Бэкап данных DEFAULT партиции в %', v_temp_backup_table;
 
                      v_sql := format('CREATE TEMP TABLE %I ON COMMIT DROP AS SELECT * FROM %I.%I',
                                      v_temp_backup_table, p_schema_name, v_default_phys_name);
                      EXECUTE v_sql;
 
                      RAISE NOTICE '[EXECUTER] Удаление DEFAULT партиции...';
                      v_sql := format('ALTER TABLE %s DROP DEFAULT PARTITION', v_full_table_name);
                      EXECUTE v_sql;
 
                      RAISE NOTICE '[EXECUTER] Добавление новой партиции % для значения %', v_part_name, v_list_val;
                      v_sql := format('ALTER TABLE %s ADD PARTITION %I VALUES(%L)',
                                      v_full_table_name, v_part_name, v_list_val);
                      EXECUTE v_sql;
 
                      RAISE NOTICE '[EXECUTER] Восстановление DEFAULT партиции %', v_default_part_name;
                      v_sql := format('ALTER TABLE %s ADD DEFAULT PARTITION %I', v_full_table_name, v_default_part_name);
                      EXECUTE v_sql;
 
                      RAISE NOTICE '[EXECUTER] Возврат данных из бэкапа...';
                      v_sql := format('INSERT INTO %s SELECT * FROM %I', v_full_table_name, v_temp_backup_table);
                      EXECUTE v_sql;
 
                      EXECUTE format('DROP TABLE IF EXISTS %I', v_temp_backup_table);
 
                      SELECT partitiontablename INTO v_default_phys_name
                      FROM pg_partitions
                      WHERE schemaname = p_schema_name AND tablename = p_table_name AND partitionisdefault = 't'
                      LIMIT 1;
                  ELSE
                      RAISE NOTICE '[EXECUTER] ADD PARTITION (LIST) для значения %', v_list_val;
                      v_sql := format('ALTER TABLE %s ADD PARTITION %I VALUES(%L)',
                                      v_full_table_name, v_part_name, v_list_val);
                      EXECUTE v_sql;
                  END IF;
              ELSE
                  RAISE NOTICE '[EXECUTER] Значение % уже есть в партициях, пропускаем.', v_list_val;
              END IF;
          END LOOP;
      END IF;
 
      -- === ЛОГИРОВАНИЕ УСПЕШНОГО ЗАВЕРШЕНИЯ (ВЕТКА ALTER) ===
      l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Partitioning (ALTER) completed successfully', 'SUCCESS');
      l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
      -- ======================================================
 
      RETURN;
  END IF;
 
  ---------------------------------------------------------------------------
  -- ВЕТКА 2: МИГРАЦИЯ / СОЗДАНИЕ
  ---------------------------------------------------------------------------
  RAISE NOTICE '[EXECUTER] Режим FULL REWRITE (Создание/Миграция/Смена типа).';
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'INFO: Режим FULL REWRITE', 'INFO');
 
  IF v_table_exists THEN
      SELECT pg_get_userbyid(c.relowner) INTO v_table_owner
      FROM pg_class c
      JOIN pg_namespace n ON n.oid = c.relnamespace
      WHERE n.nspname = p_schema_name AND c.relname = p_table_name;
      RAISE NOTICE '[EXECUTER] Текущий владелец таблицы: %', v_table_owner;
 
      SELECT array_to_string(reloptions, ',') INTO v_storage_options
      FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
      WHERE n.nspname = p_schema_name AND c.relname = p_table_name;
      IF v_storage_options IS NOT NULL AND length(v_storage_options) > 0 THEN
          v_with_clause := 'WITH (' || v_storage_options || ')';
      END IF;
  END IF;
 
  -- 3. Subpartitions
  IF p_subpartition_column IS NOT NULL THEN
     IF upper(p_subpartition_type) = 'LIST' THEN
        v_subpartition_clause := format('SUBPARTITION BY LIST(%I) SUBPARTITION TEMPLATE (', p_subpartition_column);
        FOR i IN 1..array_length(p_subpartition_list_definitions, 1) LOOP
           v_list_val := p_subpartition_list_definitions[i];
           v_subpartition_clause := v_subpartition_clause || format('SUBPARTITION sp_%s VALUES(%L)',
                                      regexp_replace(v_list_val, '[^a-zA-Z0-9_]', '', 'g'), v_list_val);
           IF i < array_length(p_subpartition_list_definitions, 1) THEN v_subpartition_clause := v_subpartition_clause || ', '; END IF;
        END LOOP;
        v_subpartition_clause := v_subpartition_clause || ', DEFAULT SUBPARTITION other_sub )';
 
     ELSIF upper(p_subpartition_type) = 'RANGE' THEN
        v_subpartition_clause := format('SUBPARTITION BY RANGE(%I) SUBPARTITION TEMPLATE ( START(%L::date) END(%L::date) EVERY(%L::interval), DEFAULT SUBPARTITION other_sub )',
                                        p_subpartition_column, p_subpartition_start_date, p_subpartition_end_date, p_subpartition_interval);
     END IF;
  END IF;
 
  -- 4. Partition Clause
  IF upper(p_partition_type) = 'RANGE' THEN
    v_partition_clause := format('PARTITION BY RANGE(%I)', p_partition_column);
  ELSIF upper(p_partition_type) = 'LIST' THEN
    v_partition_clause := format('PARTITION BY LIST(%I)', p_partition_column);
  END IF;
 
  -- 5. Partitions Generation
  v_partition_spec := '(';
  v_first_partition := TRUE;
 
-- А) Сохраняем существующие партиции
IF v_table_exists AND v_is_partitioned THEN
      FOR v_existing_partitions IN
          SELECT partitionname, partitionrangestart, partitionrangeend, partitionlistvalues
          FROM pg_partitions
          WHERE schemaname = p_schema_name AND tablename = p_table_name
            AND partitionlevel = 0 AND NOT partitionisdefault
          ORDER BY partitionname
      LOOP
          IF NOT v_first_partition THEN v_partition_spec := v_partition_spec || ', '; END IF;
 
          IF upper(p_partition_type) = 'RANGE' AND v_existing_partitions.partitionrangestart IS NOT NULL THEN
              v_range_start := split_part(v_existing_partitions.partitionrangestart, '::', 1);
              v_range_start := trim(both '''' from v_range_start);
              v_range_end := split_part(v_existing_partitions.partitionrangeend, '::', 1);
              v_range_end := trim(both '''' from v_range_end);
              v_partition_spec := v_partition_spec || format('PARTITION %I START (%L) INCLUSIVE END (%L) EXCLUSIVE',
                                  v_existing_partitions.partitionname, v_range_start, v_range_end);
 
          ELSIF upper(p_partition_type) = 'LIST' AND v_existing_partitions.partitionlistvalues IS NOT NULL THEN
              v_list_val := v_existing_partitions.partitionlistvalues;
              v_list_val := regexp_replace(v_list_val, '::[a-zA-Z0-9_ ]+', '', 'g');
              v_list_val := trim(both '{}''' from v_list_val);
              v_partition_spec := v_partition_spec || format('PARTITION %I VALUES (%L)', v_existing_partitions.partitionname, v_list_val);
          END IF;
 
          v_first_partition := FALSE;
      END LOOP;
  END IF;
 
  -- Б) Новые партиции (Генерация строки CREATE TABLE)
  IF upper(p_partition_type) = 'RANGE' THEN
 
     -- [ADDED] Спец. кейс для 9999-12-31 в REWRITE
     IF p_end_date = '9999-12-31' THEN
         v_part_name := 'p_' || to_char(p_start_date, 'YYYYMMDD');
 
         IF NOT v_first_partition THEN v_partition_spec := v_partition_spec || ', '; END IF;
 
         -- Создаем одну партицию с INCLUSIVE на конце
         v_partition_spec := v_partition_spec || format('PARTITION %I START (%L::date) END (%L::date) INCLUSIVE',
                                                         v_part_name, p_start_date, p_end_date);
         v_first_partition := FALSE;
 
     ELSE
         -- Обычный цикл
         v_curr_date := p_start_date;
         WHILE v_curr_date < p_end_date LOOP
           v_next_date := v_curr_date + p_interval;
           v_part_name := 'p_' || to_char(v_curr_date, 'YYYYMMDD');
 
           IF NOT v_first_partition THEN v_partition_spec := v_partition_spec || ', '; END IF;
 
           v_partition_spec := v_partition_spec || format('PARTITION %I START (%L::date) END (%L::date)',
                                                           v_part_name, v_curr_date, v_next_date);
           v_first_partition := FALSE;
           v_curr_date := v_next_date;
         END LOOP;
     END IF;
 
  ELSIF upper(p_partition_type) = 'LIST' THEN
     FOREACH v_list_val IN ARRAY p_list_definitions LOOP
       v_part_name := 'p_' || lower(regexp_replace(v_list_val, '[^a-zA-Z0-9_]', '', 'g'));
       IF NOT v_first_partition THEN v_partition_spec := v_partition_spec || ', '; END IF;
       v_partition_spec := v_partition_spec || format('PARTITION %I VALUES (%L)', v_part_name, v_list_val);
       v_first_partition := FALSE;
     END LOOP;
  END IF;
 
  IF NOT v_first_partition THEN v_partition_spec := v_partition_spec || ', '; END IF;
  v_partition_spec := v_partition_spec || 'DEFAULT PARTITION other';
  v_partition_spec := v_partition_spec || ')';
 
  -- 6. Execute
  EXECUTE format('DROP TABLE IF EXISTS %I.%I CASCADE', p_schema_name, v_temp_table_name);
  v_sql := format(
    'CREATE TABLE %I.%I (LIKE %s INCLUDING DEFAULTS INCLUDING CONSTRAINTS INCLUDING INDEXES) %s %s %s %s',
    p_schema_name, v_temp_table_name, v_full_table_name,
    v_with_clause,
    v_partition_clause, v_subpartition_clause, v_partition_spec
  );
  RAISE NOTICE '[EXECUTER] SQL Create: %', v_sql;
  EXECUTE v_sql;
 
  IF v_table_exists THEN
    RAISE NOTICE '[EXECUTER] Переливка данных...';
    EXECUTE format('INSERT INTO %I.%I SELECT * FROM %s', p_schema_name, v_temp_table_name, v_full_table_name);
    RAISE NOTICE '[EXECUTER] Удаление старой таблицы...';
    EXECUTE format('DROP TABLE %s CASCADE', v_full_table_name);
  END IF;
 
  EXECUTE format('ALTER TABLE %I.%I RENAME TO %I', p_schema_name, v_temp_table_name, p_table_name);
 
  -- [ADDED] Восстановление владельца (закомментировано)
  -- IF v_table_owner IS NOT NULL THEN
  --     RAISE NOTICE '[EXECUTER] Восстановление владельца: %', v_table_owner;
  --     EXECUTE format('ALTER TABLE %I.%I OWNER TO %I', p_schema_name, p_table_name, v_table_owner);
  -- END IF;
 
  -- === ЛОГИРОВАНИЕ УСПЕШНОГО ЗАВЕРШЕНИЯ (ВЕТКА REWRITE) ===
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Partitioning (REWRITE) completed successfully', 'SUCCESS');
  l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
  -- =======================================================
 
EXCEPTION WHEN OTHERS THEN
  -- === ЛОГИРОВАНИЕ ОШИБОК ===
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_error(l_log, SQLSTATE, 'ERROR: ' || SQLERRM);
  l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
  -- ==========================
 
  RAISE EXCEPTION '[EXECUTER] Ошибка: %', SQLERRM;
END;
$$;


-- source: greenplum/scripts/core/functions/proc_executor_inv.sql
-- object: s_grnplm_vd_rozn_ss_core.proc_executor_inv (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.proc_executor_inv(
    p_schema_name text,
    p_table_name text,
    p_partition_column text,
    p_partition_type text,
    p_start_date date,
    p_end_date date,
    p_interval interval,
    p_list_definitions _text,
    p_subpartition_column text,
    p_subpartition_type text,
    p_subpartition_start_date date,
    p_subpartition_end_date date,
    p_subpartition_interval interval,
    p_subpartition_list_definitions _text
)
RETURNS void
LANGUAGE plpgsql
VOLATILE
AS $$
DECLARE
  -- === ПЕРЕМЕННЫЕ ЛОГИРОВАНИЯ ===
  l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;
  v_stat_start_dt timestamp := clock_timestamp();
  -- ==============================
 
  v_full_table_name TEXT := quote_ident(p_schema_name) || '.' || quote_ident(p_table_name);
  v_temp_table_name TEXT := quote_ident(p_table_name || '_part_tmp');
  v_table_owner TEXT;
 
  v_table_exists BOOLEAN;
  v_is_partitioned BOOLEAN;
  v_existing_part_type TEXT;
 
  v_has_default BOOLEAN := FALSE;
  v_default_part_name TEXT;
  v_default_phys_name TEXT;
  v_temp_backup_table TEXT;
 
  v_curr_date DATE;
  v_next_date DATE;
  v_part_name TEXT;
  v_list_val TEXT;
 
  v_sql TEXT;
  v_partition_clause TEXT;
  v_subpartition_clause TEXT := '';
  v_partition_spec TEXT := '';
  v_storage_options TEXT;
  v_with_clause TEXT := '';
  v_check_partition_exists BOOLEAN;
 
  v_existing_partitions RECORD;
  v_first_partition BOOLEAN := TRUE;
  v_range_start TEXT;
  v_range_end TEXT;
 
  proc text := 'proc_executor_inv';
 
BEGIN
  -- === ИНИЦИАЛИЗАЦИЯ ЛОГА ===
  l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(
     proc,
     coalesce(
       s_grnplm_vd_rozn_ss_core.srv_get_parameter_value('prep_hashtag', 'run_id')::bigint,
       nextval('s_grnplm_vd_rozn_ss_core.sq_procedure_run_id'::regclass)::bigint
     )::bigint
  );
 
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
           format('START: Schema=%s, Table=%s, Type=%s', p_schema_name, p_table_name, p_partition_type),
           'START');
  -- ==========================
 
  RAISE NOTICE '[EXECUTER] Старт для %.%', p_schema_name, p_table_name;
 
  SELECT EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = p_schema_name AND tablename = p_table_name) INTO v_table_exists;
 
  IF v_table_exists THEN
     SELECT EXISTS (SELECT 1 FROM pg_partitions WHERE schemaname = p_schema_name AND tablename = p_table_name) INTO v_is_partitioned;
  ELSE
     v_is_partitioned := FALSE;
  END IF;
 
  IF v_is_partitioned THEN
      SELECT lower(partitiontype) INTO v_existing_part_type
      FROM pg_partitions
      WHERE schemaname = p_schema_name AND tablename = p_table_name
      LIMIT 1;
 
      IF v_existing_part_type IS DISTINCT FROM lower(p_partition_type) THEN
          RAISE NOTICE '[EXECUTER] КОНФЛИКТ ТИПОВ: Текущий=%, Запрашиваемый=%. Переход в режим FULL REWRITE.', v_existing_part_type, p_partition_type;
 
          l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log,
               format('INFO: Конфликт типов. Переход в режим FULL REWRITE. Existing=%s, Requested=%s', v_existing_part_type, p_partition_type),
               'INFO');
 
          v_is_partitioned := FALSE;
      END IF;
  END IF;
 
  ---------------------------------------------------------------------------
  -- ВЕТКА 1: ОБСЛУЖИВАНИЕ (ALTER TABLE)
  ---------------------------------------------------------------------------
  IF v_table_exists AND v_is_partitioned THEN
      RAISE NOTICE '[EXECUTER] Таблица существует и партиционирована корректно. Режим UPDATE (ALTER TABLE).';
      l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'INFO: Режим UPDATE (ALTER TABLE)', 'INFO');
 
      SELECT partitionname, partitiontablename INTO v_default_part_name, v_default_phys_name
      FROM pg_partitions
      WHERE schemaname = p_schema_name AND tablename = p_table_name AND partitionisdefault = 't'
      LIMIT 1;
 
      IF v_default_part_name IS NOT NULL THEN
          v_has_default := TRUE;
      END IF;
 
      -- А) RANGE
      IF upper(p_partition_type) = 'RANGE' THEN
 
        -- Спец. кейс для 9999-12-31 в ALTER
        IF p_end_date = '9999-12-31' THEN
            v_part_name := 'p_' || to_char(p_start_date, 'YYYYMMDD');
            RAISE NOTICE '[EXECUTER] мы зашли в блок с инфинити (ALTER)';
 
            SELECT EXISTS (
                SELECT 1 FROM pg_partitions
                WHERE schemaname = p_schema_name
                  AND tablename = p_table_name
                  AND (partitionname = v_part_name OR partitionrangestart LIKE '%' || p_start_date::text || '%')
            ) INTO v_check_partition_exists;
 
            IF NOT v_check_partition_exists THEN
                IF v_has_default THEN
                    RAISE NOTICE '[EXECUTER] SPLIT DEFAULT (RANGE) для периода % - %', p_start_date, p_end_date;
                    v_sql := format('ALTER TABLE %s SPLIT DEFAULT PARTITION START(%L::date) END(%L::date) INCLUSIVE INTO (PARTITION %I, PARTITION %I)',
                                    v_full_table_name, p_start_date, p_end_date, v_part_name, v_default_part_name);
                ELSE
                    RAISE NOTICE '[EXECUTER] ADD PARTITION (RANGE) для периода % - %', p_start_date, p_end_date;
                    v_sql := format('ALTER TABLE %s ADD PARTITION %I START(%L::date) END(%L::date) INCLUSIVE',
                                    v_full_table_name, v_part_name, p_start_date, p_end_date);
                END IF;
                EXECUTE v_sql;
            ELSE
                RAISE NOTICE '[EXECUTER] Партиция % уже существует, пропускаем.', v_part_name;
            END IF;
 
        -- Обычный кейс (человеческие даты)
        ELSE
            v_curr_date := p_start_date;
            WHILE v_curr_date < p_end_date LOOP
                v_next_date := v_curr_date + p_interval;
                v_part_name := 'p_' || to_char(v_curr_date, 'YYYYMMDD');
 
                SELECT EXISTS (
                    SELECT 1 FROM pg_partitions
                    WHERE schemaname = p_schema_name
                      AND tablename = p_table_name
                      AND (partitionname = v_part_name OR partitionrangestart LIKE '%' || v_curr_date::text || '%')
                ) INTO v_check_partition_exists;
 
                IF NOT v_check_partition_exists THEN
                    IF v_has_default THEN
                        RAISE NOTICE '[EXECUTER] SPLIT DEFAULT (RANGE) для периода % - %', v_curr_date, v_next_date;
                        v_sql := format('ALTER TABLE %s SPLIT DEFAULT PARTITION START(%L::date) END(%L::date) INTO (PARTITION %I, PARTITION %I)',
                                        v_full_table_name, v_curr_date, v_next_date, v_part_name, v_default_part_name);
                    ELSE
                        RAISE NOTICE '[EXECUTER] ADD PARTITION (RANGE) для периода % - %', v_curr_date, v_next_date;
                        v_sql := format('ALTER TABLE %s ADD PARTITION %I START(%L::date) END(%L::date)',
                                        v_full_table_name, v_part_name, v_curr_date, v_next_date);
                    END IF;
                    EXECUTE v_sql;
                ELSE
                    RAISE NOTICE '[EXECUTER] Партиция % уже существует, пропускаем.', v_part_name;
                END IF;
                v_curr_date := v_next_date;
            END LOOP;
        END IF;
 
      -- Б) LIST
      ELSIF upper(p_partition_type) = 'LIST' THEN
          FOREACH v_list_val IN ARRAY p_list_definitions LOOP
              v_part_name := 'p_' || lower(regexp_replace(v_list_val, '[^a-zA-Z0-9_]', '', 'g'));
              SELECT EXISTS (
                  SELECT 1 FROM pg_partitions
                  WHERE schemaname = p_schema_name
                    AND tablename = p_table_name
                    AND partitionlistvalues LIKE '%' || v_list_val || '%'
              ) INTO v_check_partition_exists;
 
              IF NOT v_check_partition_exists THEN
                  IF v_has_default THEN
                      RAISE NOTICE '[EXECUTER] Эмуляция SPLIT для LIST (GP 6 limitation) для значения %', v_list_val;
 
                      v_temp_backup_table := quote_ident(p_table_name || '_def_bak_' || floor(random()*10000)::text);
                      RAISE NOTICE '[EXECUTER] Бэкап данных DEFAULT партиции в %', v_temp_backup_table;
 
                      v_sql := format('CREATE TEMP TABLE %I ON COMMIT DROP AS SELECT * FROM %I.%I',
                                      v_temp_backup_table, p_schema_name, v_default_phys_name);
                      EXECUTE v_sql;
 
                      RAISE NOTICE '[EXECUTER] Удаление DEFAULT партиции...';
                      v_sql := format('ALTER TABLE %s DROP DEFAULT PARTITION', v_full_table_name);
                      EXECUTE v_sql;
 
                      RAISE NOTICE '[EXECUTER] Добавление новой партиции % для значения %', v_part_name, v_list_val;
                      v_sql := format('ALTER TABLE %s ADD PARTITION %I VALUES(%L)',
                                      v_full_table_name, v_part_name, v_list_val);
                      EXECUTE v_sql;
 
                      RAISE NOTICE '[EXECUTER] Восстановление DEFAULT партиции %', v_default_part_name;
                      v_sql := format('ALTER TABLE %s ADD DEFAULT PARTITION %I', v_full_table_name, v_default_part_name);
                      EXECUTE v_sql;
 
                      RAISE NOTICE '[EXECUTER] Возврат данных из бэкапа...';
                      v_sql := format('INSERT INTO %s SELECT * FROM %I', v_full_table_name, v_temp_backup_table);
                      EXECUTE v_sql;
 
                      EXECUTE format('DROP TABLE IF EXISTS %I', v_temp_backup_table);
 
                      SELECT partitiontablename INTO v_default_phys_name
                      FROM pg_partitions
                      WHERE schemaname = p_schema_name AND tablename = p_table_name AND partitionisdefault = 't'
                      LIMIT 1;
                  ELSE
                      RAISE NOTICE '[EXECUTER] ADD PARTITION (LIST) для значения %', v_list_val;
                      v_sql := format('ALTER TABLE %s ADD PARTITION %I VALUES(%L)',
                                      v_full_table_name, v_part_name, v_list_val);
                      EXECUTE v_sql;
                  END IF;
              ELSE
                  RAISE NOTICE '[EXECUTER] Значение % уже есть в партициях, пропускаем.', v_list_val;
              END IF;
          END LOOP;
      END IF;
 
      -- === ЛОГИРОВАНИЕ УСПЕШНОГО ЗАВЕРШЕНИЯ (ВЕТКА ALTER) ===
      l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Partitioning (ALTER) completed successfully', 'SUCCESS');
      l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
      -- ======================================================
 
      RETURN;
  END IF;
 
  ---------------------------------------------------------------------------
  -- ВЕТКА 2: МИГРАЦИЯ / СОЗДАНИЕ
  ---------------------------------------------------------------------------
  RAISE NOTICE '[EXECUTER] Режим FULL REWRITE (Создание/Миграция/Смена типа).';
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'INFO: Режим FULL REWRITE', 'INFO');
 
  IF v_table_exists THEN
      SELECT pg_get_userbyid(c.relowner) INTO v_table_owner
      FROM pg_class c
      JOIN pg_namespace n ON n.oid = c.relnamespace
      WHERE n.nspname = p_schema_name AND c.relname = p_table_name;
      RAISE NOTICE '[EXECUTER] Текущий владелец таблицы: %', v_table_owner;
 
      SELECT array_to_string(reloptions, ',') INTO v_storage_options
      FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
      WHERE n.nspname = p_schema_name AND c.relname = p_table_name;
      IF v_storage_options IS NOT NULL AND length(v_storage_options) > 0 THEN
          v_with_clause := 'WITH (' || v_storage_options || ')';
      END IF;
  END IF;
 
  -- 3. Subpartitions
  IF p_subpartition_column IS NOT NULL THEN
     IF upper(p_subpartition_type) = 'LIST' THEN
        v_subpartition_clause := format('SUBPARTITION BY LIST(%I) SUBPARTITION TEMPLATE (', p_subpartition_column);
        FOR i IN 1..array_length(p_subpartition_list_definitions, 1) LOOP
           v_list_val := p_subpartition_list_definitions[i];
           v_subpartition_clause := v_subpartition_clause || format('SUBPARTITION sp_%s VALUES(%L)',
                                      regexp_replace(v_list_val, '[^a-zA-Z0-9_]', '', 'g'), v_list_val);
           IF i < array_length(p_subpartition_list_definitions, 1) THEN v_subpartition_clause := v_subpartition_clause || ', '; END IF;
        END LOOP;
        v_subpartition_clause := v_subpartition_clause || ', DEFAULT SUBPARTITION other_sub )';
 
     ELSIF upper(p_subpartition_type) = 'RANGE' THEN
        v_subpartition_clause := format('SUBPARTITION BY RANGE(%I) SUBPARTITION TEMPLATE ( START(%L::date) END(%L::date) EVERY(%L::interval), DEFAULT SUBPARTITION other_sub )',
                                        p_subpartition_column, p_subpartition_start_date, p_subpartition_end_date, p_subpartition_interval);
     END IF;
  END IF;
 
  -- 4. Partition Clause
  IF upper(p_partition_type) = 'RANGE' THEN
    v_partition_clause := format('PARTITION BY RANGE(%I)', p_partition_column);
  ELSIF upper(p_partition_type) = 'LIST' THEN
    v_partition_clause := format('PARTITION BY LIST(%I)', p_partition_column);
  END IF;
 
  -- 5. Partitions Generation
  v_partition_spec := '(';
  v_first_partition := TRUE;
 
-- А) Сохраняем существующие партиции
IF v_table_exists AND v_is_partitioned THEN
      FOR v_existing_partitions IN
          SELECT partitionname, partitionrangestart, partitionrangeend, partitionlistvalues
          FROM pg_partitions
          WHERE schemaname = p_schema_name AND tablename = p_table_name
            AND partitionlevel = 0 AND NOT partitionisdefault
          ORDER BY partitionname
      LOOP
          IF NOT v_first_partition THEN v_partition_spec := v_partition_spec || ', '; END IF;
 
          IF upper(p_partition_type) = 'RANGE' AND v_existing_partitions.partitionrangestart IS NOT NULL THEN
              v_range_start := split_part(v_existing_partitions.partitionrangestart, '::', 1);
              v_range_start := trim(both '''' from v_range_start);
              v_range_end := split_part(v_existing_partitions.partitionrangeend, '::', 1);
              v_range_end := trim(both '''' from v_range_end);
              v_partition_spec := v_partition_spec || format('PARTITION %I START (%L) INCLUSIVE END (%L) EXCLUSIVE',
                                  v_existing_partitions.partitionname, v_range_start, v_range_end);
 
          ELSIF upper(p_partition_type) = 'LIST' AND v_existing_partitions.partitionlistvalues IS NOT NULL THEN
              v_list_val := v_existing_partitions.partitionlistvalues;
              v_list_val := regexp_replace(v_list_val, '::[a-zA-Z0-9_ ]+', '', 'g');
              v_list_val := trim(both '{}''' from v_list_val);
              v_partition_spec := v_partition_spec || format('PARTITION %I VALUES (%L)', v_existing_partitions.partitionname, v_list_val);
          END IF;
 
          v_first_partition := FALSE;
      END LOOP;
  END IF;
 
  -- Б) Новые партиции (Генерация строки CREATE TABLE)
  IF upper(p_partition_type) = 'RANGE' THEN
 
     -- [ADDED] Спец. кейс для 9999-12-31 в REWRITE
     IF p_end_date = '9999-12-31' THEN
         v_part_name := 'p_' || to_char(p_start_date, 'YYYYMMDD');
 
         IF NOT v_first_partition THEN v_partition_spec := v_partition_spec || ', '; END IF;
 
         -- Создаем одну партицию с INCLUSIVE на конце
         v_partition_spec := v_partition_spec || format('PARTITION %I START (%L::date) END (%L::date) INCLUSIVE',
                                                         v_part_name, p_start_date, p_end_date);
         v_first_partition := FALSE;
 
     ELSE
         -- Обычный цикл
         v_curr_date := p_start_date;
         WHILE v_curr_date < p_end_date LOOP
           v_next_date := v_curr_date + p_interval;
           v_part_name := 'p_' || to_char(v_curr_date, 'YYYYMMDD');
 
           IF NOT v_first_partition THEN v_partition_spec := v_partition_spec || ', '; END IF;
 
           v_partition_spec := v_partition_spec || format('PARTITION %I START (%L::date) END (%L::date)',
                                                           v_part_name, v_curr_date, v_next_date);
           v_first_partition := FALSE;
           v_curr_date := v_next_date;
         END LOOP;
     END IF;
 
  ELSIF upper(p_partition_type) = 'LIST' THEN
     FOREACH v_list_val IN ARRAY p_list_definitions LOOP
       v_part_name := 'p_' || lower(regexp_replace(v_list_val, '[^a-zA-Z0-9_]', '', 'g'));
       IF NOT v_first_partition THEN v_partition_spec := v_partition_spec || ', '; END IF;
       v_partition_spec := v_partition_spec || format('PARTITION %I VALUES (%L)', v_part_name, v_list_val);
       v_first_partition := FALSE;
     END LOOP;
  END IF;
 
  IF NOT v_first_partition THEN v_partition_spec := v_partition_spec || ', '; END IF;
  v_partition_spec := v_partition_spec || 'DEFAULT PARTITION other';
  v_partition_spec := v_partition_spec || ')';
 
  -- 6. Execute
  EXECUTE format('DROP TABLE IF EXISTS %I.%I CASCADE', p_schema_name, v_temp_table_name);
  v_sql := format(
    'CREATE TABLE %I.%I (LIKE %s INCLUDING DEFAULTS INCLUDING CONSTRAINTS INCLUDING INDEXES) %s %s %s %s',
    p_schema_name, v_temp_table_name, v_full_table_name,
    v_with_clause,
    v_partition_clause, v_subpartition_clause, v_partition_spec
  );
  RAISE NOTICE '[EXECUTER] SQL Create: %', v_sql;
  EXECUTE v_sql;
 
  IF v_table_exists THEN
    RAISE NOTICE '[EXECUTER] Переливка данных...';
    EXECUTE format('INSERT INTO %I.%I SELECT * FROM %s', p_schema_name, v_temp_table_name, v_full_table_name);
    RAISE NOTICE '[EXECUTER] Удаление старой таблицы...';
    EXECUTE format('DROP TABLE %s CASCADE', v_full_table_name);
  END IF;
 
  EXECUTE format('ALTER TABLE %I.%I RENAME TO %I', p_schema_name, v_temp_table_name, p_table_name);
 
  -- [ADDED] Восстановление владельца (закомментировано)
  -- IF v_table_owner IS NOT NULL THEN
  --     RAISE NOTICE '[EXECUTER] Восстановление владельца: %', v_table_owner;
  --     EXECUTE format('ALTER TABLE %I.%I OWNER TO %I', p_schema_name, p_table_name, v_table_owner);
  -- END IF;
 
  -- === ЛОГИРОВАНИЕ УСПЕШНОГО ЗАВЕРШЕНИЯ (ВЕТКА REWRITE) ===
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'Partitioning (REWRITE) completed successfully', 'SUCCESS');
  l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
  -- =======================================================
 
EXCEPTION WHEN OTHERS THEN
  -- === ЛОГИРОВАНИЕ ОШИБОК ===
  l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_error(l_log, SQLSTATE, 'ERROR: ' || SQLERRM);
  l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
  -- ==========================
 
  RAISE EXCEPTION '[EXECUTER] Ошибка: %', SQLERRM;
END;
$$;


-- source: greenplum/scripts/core/functions/proc_orchestrator.sql
-- object: s_grnplm_vd_rozn_ss_core.proc_orchestrator (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.proc_orchestrator(p_schema_name text, p_table_name text, p_partition_column text, p_partition_type text, p_start_date date, p_end_date date, p_interval interval, p_list_definitions _text, p_subpartition_column text, p_subpartition_type text, p_subpartition_start_date date, p_subpartition_end_date date, p_subpartition_interval interval, p_subpartition_list_definitions _text)
	RETURNS void
	LANGUAGE plpgsql
	VOLATILE
AS $$

declare

  v_preview boolean;

  v_sub_preview boolean;

  v_table_owner text;

  -- инициализация лога

  l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;

  proc text := 'proc_orchestrator';

begin

  -- Инициализация лога
   l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(
   proc,
   coalesce(
   s_grnplm_vd_rozn_ss_core.srv_get_parameter_value('prep_hashtag', 'run_id')::bigint,
   nextval('s_grnplm_vd_rozn_ss_core.sq_procedure_run_id'::regclass)::bigint
   )::bigint
   );

       l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,FORMAT('p_schema_name = %s, p_table_name =  %s, p_partition_column = %s, p_partition_type = %s, p_start_date = %s, p_end_date = %s, p_interval = %s, p_list_definitions = %s, p_subpartition_column = %s, p_subpartition_type = %s, p_subpartition_start_date = %s, p_subpartition_end_date = %s, p_subpartition_interval = %s,p_subpartition_list_definitions = %s',

                            p_schema_name, p_table_name, p_partition_column, p_partition_type, p_start_date, p_end_date,p_interval, p_list_definitions, p_subpartition_column, p_subpartition_type, p_subpartition_start_date, p_subpartition_end_date,p_subpartition_interval, p_subpartition_list_definitions)

           ,'START');

  RAISE NOTICE '[ORCHESTRATOR] Начало работы...';

  RAISE NOTICE '[ORCHESTRATOR] Основная партиция: %.% (%)', p_schema_name, p_table_name, p_partition_type;

  IF p_subpartition_column IS NOT NULL THEN

    RAISE NOTICE '[ORCHESTRATOR] Субпартиция: % (%)', p_subpartition_column, p_subpartition_type;

  ELSE

    RAISE NOTICE '[ORCHESTRATOR] Субпартиции нет';

  END IF;

 

  RAISE NOTICE '[ORCHESTRATOR] >> Вызов proc_analyzer...';

  l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,'Вызов анализатора'

           ,'INFO');

  v_preview := s_grnplm_vd_rozn_ss_core.proc_analyzer(

    p_schema_name, p_table_name, p_partition_column, p_partition_type,

    p_start_date, p_end_date, p_interval, p_list_definitions

  );

 

  IF p_subpartition_column IS NOT NULL THEN

    v_sub_preview := s_grnplm_vd_rozn_ss_core.proc_analyzer(

    p_schema_name, p_table_name, p_subpartition_column, p_subpartition_type,

    p_subpartition_start_date, p_subpartition_end_date, p_subpartition_interval, p_subpartition_list_definitions

  );

  END IF;

 

  RAISE NOTICE '[ORCHESTRATOR] Результат proc_analyzer: %', v_preview;

  IF p_subpartition_column IS NOT NULL THEN

    RAISE NOTICE '[ORCHESTRATOR] Результат proc_analyzer для субпартиции: %', v_sub_preview;

  END IF;

 

  IF v_sub_preview AND NOT v_preview then

        RAISE NOTICE '[ORCHESTRATOR] [ERROR] Неверный ввод. Партиция уже существует, а субпартиции нет';

        l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_error(l_log,'Неверный ввод. Партиция уже существует, а субпартиции нет','ERROR'||SQLERRM);

        RETURN;

  END IF;

 

  IF v_preview then

        SELECT pg_get_userbyid(c.relowner) INTO v_table_owner

      FROM pg_class c

      JOIN pg_namespace n ON n.oid = c.relnamespace

      WHERE n.nspname = p_schema_name AND c.relname = p_table_name;

      RAISE NOTICE '[EXECUTER] Текущий владелец таблицы: %', v_table_owner;

    

  if v_table_owner like '%ppl%' then

     

    RAISE NOTICE '[ORCHESTRATOR] >> Сохраняем зависимостей (SAVE)...';

    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,'Вызов менеджера зависимостей [SAVE]'

           ,'INFO');

    PERFORM s_grnplm_vd_rozn_ss_core.proc_dependency_manager(

      'SAVE', p_schema_name, p_table_name

    );

 

    RAISE NOTICE '[ORCHESTRATOR] >> Вызов proc_executor...';

    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,'Вызов исполнителя'

           ,'INFO');

    PERFORM s_grnplm_vd_rozn_ss_core.proc_executor(

      p_schema_name, p_table_name,

      p_partition_column, p_partition_type,

      p_start_date, p_end_date, p_interval, p_list_definitions,

      p_subpartition_column, p_subpartition_type,

      p_subpartition_start_date, p_subpartition_end_date,

      p_subpartition_interval, p_subpartition_list_definitions

    );

 

    RAISE NOTICE '[ORCHESTRATOR] % партиционирование для таблицы %.% успешно завершено',

      p_partition_type, p_schema_name, p_table_name;

 

    -- ЗАПУСУКАЕМ МЕНЕДЖЕР ЗАВИСИМОМТЕЙ, ОН ВОССТАНОВИТ ВЬЮ И ПРАВА НА НИХ, В ТОМ ЧИСЛЕ И ПРАВА НА САМУ ТАБЛИЦУ

    RAISE NOTICE '[ORCHESTRATOR] >> Восстанавливаем зависимости (RESTORE)...';

    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,'Вызов менеджера зависимостей [RESTORE]'

           ,'INFO');

    PERFORM s_grnplm_vd_rozn_ss_core.proc_dependency_manager(

      'RESTORE', p_schema_name, p_table_name

    );

 

        -- УДАЛЯЕМ ТАБЛИЦЫ ИЗ МЕНЕДЖЕРА ЗАВИСИМОСТЕЙ

--        Drop table s_grnplm_vd_rozn_ss_core.temp_saved_ddl cascade;

--        RAISE NOTICE '[ORCHESTRATOR] Таблица s_grnplm_vd_rozn_ss_core.temp_saved_ddl была удалена';

--        drop table  s_grnplm_vd_rozn_ss_core.temp_saved_grants cascade;

--        RAISE NOTICE '[ORCHESTRATOR] Таблица s_grnplm_vd_rozn_ss_core.temp_saved_grants была удалена';

--        l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

--               ,'Удалены таблицы temp_saved_ddl и temp_saved_grants'

--               ,'INFO');

--         l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

--               ,'Оркестратор завершил работу'

--               ,'SUCCESS');

--         l_log:=s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);     

   else

       if v_table_owner like '%etl%' then

                     RAISE NOTICE '[ORCHESTRATOR] >> Сохраняем зависимостей (SAVE)...';

    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,'Вызов менеджера зависимостей [SAVE]'

           ,'INFO');

    PERFORM s_grnplm_vd_rozn_ss_core.proc_dependency_manager_inv(

      'SAVE', p_schema_name, p_table_name

    );

 

    RAISE NOTICE '[ORCHESTRATOR] >> Вызов proc_executor_inv...';

    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,'Вызов исполнителя'

           ,'INFO');

    PERFORM s_grnplm_vd_rozn_ss_core.proc_executor_inv(

      p_schema_name, p_table_name,

      p_partition_column, p_partition_type,

      p_start_date, p_end_date, p_interval, p_list_definitions,

      p_subpartition_column, p_subpartition_type,

      p_subpartition_start_date, p_subpartition_end_date,

      p_subpartition_interval, p_subpartition_list_definitions

    );

 

    RAISE NOTICE '[ORCHESTRATOR] % партиционирование для таблицы %.% успешно завершено',

      p_partition_type, p_schema_name, p_table_name;

 

    -- ЗАПУСУКАЕМ МЕНЕДЖЕР ЗАВИСИМОМТЕЙ, ОН ВОССТАНОВИТ ВЬЮ И ПРАВА НА НИХ, В ТОМ ЧИСЛЕ И ПРАВА НА САМУ ТАБЛИЦУ

    RAISE NOTICE '[ORCHESTRATOR] >> Восстанавливаем зависимости (RESTORE)...';

    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,'Вызов менеджера зависимостей [RESTORE]'

           ,'INFO');

    PERFORM s_grnplm_vd_rozn_ss_core.proc_dependency_manager_inv(

      'RESTORE', p_schema_name, p_table_name

    );

 

--         УДАЛЯЕМ ТАБЛИЦЫ ИЗ МЕНЕДЖЕРА ЗАВИСИМОСТЕЙ

--        Drop table s_grnplm_vd_rozn_ss_core.temp_saved_ddl cascade;

--        RAISE NOTICE '[ORCHESTRATOR] Таблица s_grnplm_vd_rozn_ss_core.temp_saved_ddl была удалена';

--        drop table  s_grnplm_vd_rozn_ss_core.temp_saved_grants cascade;

--        RAISE NOTICE '[ORCHESTRATOR] Таблица s_grnplm_vd_rozn_ss_core.temp_saved_grants была удалена';

--        l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

--               ,'Удалены таблицы temp_saved_ddl и temp_saved_grants'

--               ,'INFO');

--         l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

--               ,'Оркестратор завершил работу'

--               ,'SUCCESS');

--         l_log:=s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);     

       end if;

  end if;

  ELSE

    RAISE NOTICE '[ORCHESTRATOR] Партиционирование не требуется (preview вернул false)';

       l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

                 ,'Партиционирование не требуется'

                 ,'INFO');

       l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

                 ,'Оркестратор завершил работу'

                 ,'SUCCESS');

       l_log:=s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);   

  END IF;

 

  RAISE NOTICE '[ORCHESTRATOR] Завершено';

end;

 

 




$$
EXECUTE ON ANY;


-- source: greenplum/scripts/core/functions/srv_partition_mng.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_partition_mng (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_partition_mng(p_json_data text)
	RETURNS void
	LANGUAGE plpgsql
	VOLATILE
AS $$
	
DECLARE

  v_json_array jsonb;

  v_json_element jsonb;

 

  -- Переменные для парсинга

  v_schema_name text;

  v_table_name text;

  v_partition_column text;

  v_partition_type text;

 

  v_start_date date;

  v_end_date date;

  v_interval interval;

  v_list_definitions text[];

 

  v_sub_column text;

  v_sub_type text;

  v_sub_start date;

  v_sub_end date;

  v_sub_interval interval;

  v_sub_list text[];

 

  v_op_plan jsonb;

  v_sub_part jsonb;

  v_sub_op_plan jsonb;

  proc text := 'srv_partition_mng';

  v_raw_input text;


  -- инициализациия логирования

  l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;

begin

-- Инициализация лога
   l_log := s_grnplm_vd_rozn_ss_core.srv_create_log(
   proc,
   coalesce(
   s_grnplm_vd_rozn_ss_core.srv_get_parameter_value('prep_hashtag', 'run_id')::bigint,
   nextval('s_grnplm_vd_rozn_ss_core.sq_procedure_run_id'::regclass)::bigint
   )::bigint
   );

  l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,FORMAT('p_json_data = %s',

                            p_json_data)

           ,'START');


  RAISE NOTICE '[PARSER] ===== НАЧАЛО ОБРАБОТКИ =====';

   IF p_json_data IS NULL OR p_json_data = '' then 
    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,'Парсер завершил работу'

           ,'SUCCESS');

         l_log:=s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
      RETURN;
   end if;

  -- 1. Подготовка входных данных: Превращаем список объектов в валидный JSON-массив

  -- Если входные данные уже массив "[...]", оставляем как есть.

  -- Если это "OBJ, OBJ", оборачиваем в "[OBJ, OBJ]".

  v_raw_input := trim(p_json_data);

 

  IF left(v_raw_input, 1) <> '[' THEN

     v_raw_input := '[' || v_raw_input || ']';

  END IF;

 

  -- Попытка распарсить как JSON массив

  BEGIN

    v_json_array := v_raw_input::jsonb;

  EXCEPTION WHEN OTHERS then

    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_error(l_log,SQLSTATE,'ERROR'||SQLERRM);

       l_log:=s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

    RAISE EXCEPTION '[PARSER] Ошибка валидации JSON. Убедитесь, что объекты разделены запятыми. Ошибка: %', SQLERRM;

  END;

 

  -- 2. ЦИКЛ ПО ВСЕМ ОБЪЕКТАМ В МАССИВЕ

  FOR v_json_element IN SELECT * FROM jsonb_array_elements(v_json_array)

  LOOP

      RAISE NOTICE '[PARSER] ---> Обработка следующего объекта конфигурации...';

 

      -- Сброс переменных перед каждой итерацией

      v_sub_column := NULL; v_sub_type := NULL; v_sub_start := NULL;

      v_sub_end := NULL; v_sub_interval := NULL; v_sub_list := NULL;

 

      -- 2.1. Парсинг основного уровня

      v_schema_name := v_json_element->>'schema_name';

      v_table_name := v_json_element->>'table_name';

      v_partition_column := v_json_element->>'partition_column';

      v_partition_type := upper(v_json_element->>'partition_type');

      v_op_plan := v_json_element->'operation_plan';

 

      RAISE NOTICE '[PARSER] Схема=%, Таблица=%, Тип=%', v_schema_name, v_table_name, v_partition_type;

      l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,FORMAT('Схема=%s, Таблица=%s, Тип=%s',

                            v_schema_name, v_table_name, v_partition_type)

           ,'INFO'); 

 

      -- Парсинг параметров основного уровня

      IF v_partition_type = 'RANGE' THEN

         v_start_date := (v_op_plan->>'start_date')::date;

         v_end_date := (v_op_plan->>'end_date')::date;

         v_interval := (v_op_plan->>'interval')::interval;

         v_list_definitions := NULL;

      ELSIF v_partition_type = 'LIST' THEN

         SELECT array_agg(x) INTO v_list_definitions

         FROM jsonb_array_elements_text(v_op_plan->'definitions') t(x);

         v_start_date := NULL; v_end_date := NULL; v_interval := NULL;

      END IF;

 

      -- 2.2. Парсинг Субпартиций (если есть)

      IF v_json_element ? 'subpartition' AND (v_json_element->'subpartition') IS NOT NULL THEN

         v_sub_part := v_json_element->'subpartition';

         v_sub_column := v_sub_part->>'partition_column';

         v_sub_type := upper(v_sub_part->>'partition_type');

         v_sub_op_plan := v_sub_part->'operation_plan';

 

         RAISE NOTICE '[PARSER] Найдена субпартиция: Колонка=%, Тип=%', v_sub_column, v_sub_type;

         l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,FORMAT('Найдена субпартиция: Колонка=%s, Тип=%s',

                            v_sub_column, v_sub_type)

           ,'INFO');

 

         IF v_sub_type = 'RANGE' THEN

            v_sub_start := (v_sub_op_plan->>'start_date')::date;

            v_sub_end := (v_sub_op_plan->>'end_date')::date;

            v_sub_interval := (v_sub_op_plan->>'interval')::interval;

         ELSIF v_sub_type = 'LIST' THEN

            SELECT array_agg(x) INTO v_sub_list

            FROM jsonb_array_elements_text(v_sub_op_plan->'definitions') t(x);

         END IF;

      END IF;

 

      -- 3. Вызов Оркестратора для текущего объекта

      PERFORM s_grnplm_vd_rozn_ss_core.proc_orchestrator(

        v_schema_name, v_table_name,

        v_partition_column, v_partition_type,

        v_start_date, v_end_date, v_interval, v_list_definitions,

        v_sub_column, v_sub_type,

        v_sub_start, v_sub_end, v_sub_interval, v_sub_list

      );

 

      RAISE NOTICE '[PARSER] <--- Объект обработан успешно.';

      l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log

           ,'Парсер завершил работу'

           ,'SUCCESS');

         l_log:=s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

 

  END LOOP;

 

  RAISE NOTICE '[PARSER] ===== ВСЕ ЗАДАЧИ ВЫПОЛНЕНЫ =====';

  exception when others then

  l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_error(l_log,SQLSTATE,'ERROR'||SQLERRM);

  l_log:=s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);

END;

$$
EXECUTE ON ANY;


-- source: greenplum/scripts/core/functions/srv_set_parameter_value.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_set_parameter_value (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_set_parameter_value(p_process_cd character varying, p_parameter_cd character varying, p_parameter_value_txt text)
 RETURNS void
 LANGUAGE plpgsql
 SET search_path TO 's_grnplm_vd_rozn_ss_core'
AS $function$
	
begin
    if exists(select null from srv_etl_params where parameter_cd=p_parameter_cd and process_cd=p_process_cd) then
    	update  srv_etl_params
    	set parameter_value_txt=p_parameter_value_txt
    	where parameter_cd=p_parameter_cd
    	 and process_cd=p_process_cd;
    else
    	insert into srv_etl_params(process_cd, parameter_cd, parameter_value_txt)
    	values(p_process_cd,p_parameter_cd,p_parameter_value_txt);
	end if;
end

$function$;



-- source: greenplum/scripts/stg/functions/srv_check_source_status.sql
-- object: s_grnplm_vd_rozn_ss_stg.srv_check_source_status (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_stg.srv_check_source_status(datamart_nm text, log_level text)
 RETURNS boolean
 LANGUAGE plpgsql
 SET search_path TO '"s_grnplm_vd_rozn_ss_core', 's_grnplm_vd_rozn_ss_stg"'
AS $function$

declare
	process_array text[];
	parameter_array text[];
	process text;
	param text;
	criterion_array text[];
	criterio text;
	l_run_func_name text;


	l_log s_grnplm_vd_rozn_ss_core.tp_log_instance;
	l_stats bigint;
	
begin
	
	l_run_func_name := 'check_source_status';
	l_log:=s_grnplm_vd_rozn_ss_core.srv_create_log(l_run_func_name);
    l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, l_run_func_name || ' datamart = ' || datamart_nm || ' log_level = ' ||  log_level, 'START');
   
   
   drop table if exists error_status;
   create temp table error_status(
   		error_sources text
   );
	
	process_array := array(select distinct process_cd from s_grnplm_vd_rozn_ss_core.source_ready_criterion where datamart_name = datamart_nm);
	raise notice '%', process_array;

	foreach process in array process_array
		loop
			drop table if exists tmp;
			create temp table tmp (
				ready bool);
			
			criterion_array := array(select distinct ready_criterion from s_grnplm_vd_rozn_ss_core.source_ready_criterion where datamart_name = datamart_nm and process_cd = process);
			foreach criterio in array criterion_array
				loop
					execute format(
						'insert into tmp select %s',
						(select distinct '''' || etl.parameter_value_txt ||'''' || ' ' || crit.ready_criterion as source_ready from s_grnplm_vd_rozn_ss_core.source_ready_criterion crit
						inner join s_grnplm_vd_rozn_ss_core.srv_etl_params etl
						on crit.datamart_name = datamart_nm and crit.process_cd = process and crit.ready_criterion = (select format('%s',criterio)) and crit.process_cd = etl.process_cd and crit.parameter_cd = etl.parameter_cd)
					);
				end loop;
			
			if log_level = 'ERROR'
			then
			
				if (select false in (select ready from tmp) is true) or ((select * from tmp) is null)
					then 
						l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'source ' || process || ' is not ready', 'ERROR');
						insert into error_status 
						values (process);
					else 
						l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'source ' || process || ' is ready', 'INFO');
				end if;		
			
			else
			
				if (select false in (select ready from tmp) is true)
					then 
						l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'WARNING! source ' || process || ' is not ready', 'INFO');
						insert into error_status 
						values (process);
					else 
						l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'source ' || process || ' is ready', 'INFO');
				end if;	
					
			end if;
		
		end loop;

		if (select count(*) from error_status) > 0 and log_level = 'ERROR'
			then
				l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'sources ' || array(select error_sources from error_status)::text || ' are not ready', 'ERROR');
				l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
				insert into s_grnplm_vd_rozn_ss_core.srv_save_run_id values (l_log.run_id, l_run_func_name, 'ERROR', 'sources ' || array(select error_sources from error_status)::text || ' are not ready');
				return false;
			elsif (select count(*) from error_status) > 0 and log_level = 'WARNING'
			then
				l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'WARNING! sources ' || array(select error_sources from error_status)::text || ' are not ready', 'SUCCESS');
				l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
				perform s_grnplm_vd_rozn_ss_core.srv_set_parameter_value('CHECK_SOURCE_' || datamart_nm, 'LOAD_DT', cast(current_date as varchar(20)));
				return true;
			else
				l_log:=s_grnplm_vd_rozn_ss_core.srv_add_log_entry(l_log, 'all sources are ready', 'SUCCESS');
				l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);	
				perform s_grnplm_vd_rozn_ss_core.srv_set_parameter_value('CHECK_SOURCE_' || datamart_nm, 'LOAD_DT', cast(current_date as varchar(20)));
				return true;
		end if;
	
	exception when others then
	
		l_log := s_grnplm_vd_rozn_ss_core.srv_add_log_error(l_log, SQLSTATE, SQLERRM);
		l_log := s_grnplm_vd_rozn_ss_core.srv_save_log(l_log);
		insert into s_grnplm_vd_rozn_ss_core.srv_save_run_id values (l_log.run_id, l_run_func_name, 'ERROR', SQLSTATE||', '||SQLERRM);
	
		return false;

end;

$function$;



-- source: greenplum/scripts/core/functions/srv_update_etl_table_bk9scn.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_update_etl_table_bk9scn (function)
CREATE OR REPLACE FUNCTION s_grnplm_vd_rozn_ss_core.srv_update_etl_table_bk9scn(p_scenariocd character varying, p_description character varying, p_sql_level integer, p_sql_thread integer, p_sql_order integer, p_func_params text, p_func_schema character varying, p_func_name character varying, p_is_etl_param boolean)
 RETURNS void
 LANGUAGE plpgsql
AS $function$
declare
  v_func_params text;
  v_sql_line text;
  func_string varchar;
  sql_line_string varchar;
begin
  -- Создаем временную таблицу для хранения имени функции и соответствующую ей строку sql_line
  drop table if exists _temp_func_name_line;
  create temp table _temp_func_name_line  as
  select sql_line, function_name
  from (
        -- Выполняется парсинг строки sql_line до выделения имени функции
           with get_name as (
               SELECT sql_line,
                      split_part(
                              split_part(
                                      regexp_replace(sql_line, '\s+', '', 'g'), -- Удаляем все пробелы
                                      '.',
                                      2 -- Берем вторую часть после точки
                                  ),
                              '(',
                              1 -- Берем первую часть до открывающей скобки
                          ) AS function_name
               FROM s_grnplm_vd_rozn_ss_stg.etl_bk9scn
               where 1 = 1
                     and scenariocd = p_scenariocd
           )
           select sql_line, function_name
           from get_name
           where function_name = p_func_name
       ) a
    ;
  -- добавляем в значения sqli_line и func_name в переменные для дальнейшего редактирования таблицы etl_bk9scn
    select function_name into func_string from _temp_func_name_line;
    select sql_line into sql_line_string from _temp_func_name_line;

  -- если имя передаваемой в параметры функции уже существует в таблице etl_bk9scn
  -- то выполняется ее удаление и далее вставляется новая редакция строки sql_line для этой функции в etl_bk9scn
  if func_string = p_func_name then
      delete from s_grnplm_vd_rozn_ss_stg.etl_bk9scn
      where sql_line = sql_line_string and scenariocd = p_scenariocd;
  end if;

  if p_is_etl_param is false then
    -- преобразовываем перечисление параметров в форму для sql_string , заключив каждый параметр в квадратные скобки
    select string_agg(format('[%s]', trim(val)), ', ')
      into v_func_params
      from unnest(string_to_array(p_func_params, ',')) AS val;
  else
      select string_agg(format('%s', trim(val)), ', ')
      into v_func_params
      from unnest(string_to_array(p_func_params, ',')) AS val;
  end if;

  -- получаем строку '[param], [param2], ...'
  v_sql_line := format($f$select %I.%I(%s) $f$, p_func_schema, p_func_name, v_func_params);
  -- если данных аналогичных данных нет, добавляем строку
  -- представляется рудеминтарным блоком, так как выше уже выполняется поиск добавляемой\редактируемой функции
  -- в таблицу etl_bk9scn и удаление ее из таблицы, если совпадение найдено
  -- что уже предупреждает возникновение дублей
  if not exists (
  select 1
  from s_grnplm_vd_rozn_ss_stg.etl_bk9scn
  where scenariocd = p_scenariocd
    and sql_line = v_sql_line
  )
  then
    insert into s_grnplm_vd_rozn_ss_stg.etl_bk9scn (dmmartcd, scenariocd, sql_level, sql_thread, sql_order, sql_line, description)
    values (
      's_grnplm_vd_rozn_ss_stg', p_scenariocd, p_sql_level::int, p_sql_thread::int, p_sql_order::int, v_sql_line, p_description
    );
    raise notice 'Выполнена вставка данных для потока  %.%', p_func_schema, p_func_name;
  else
    raise notice 'Данные для потока  %.% уже существуют', p_func_schema, p_func_name;
  end if;
end;
$function$;



-- source: greenplum/scripts/stg/functions/srv_update_stg_mzp_nspk.sql
-- object: s_grnplm_vd_rozn_ss_stg.srv_update_stg_mzp_nspk (function)
create or replace function s_grnplm_vd_rozn_ss_stg.srv_update_stg_mzp_nspk()
returns bool
volatile
security invoker
language plpgsql
as
$$
begin

    -- удаляем таблицу, если существует
    execute 'drop table if exists s_grnplm_vd_rozn_ss_stg.t_stg_ft_txn_det_union cascade';

    -- создаём таблицу заново
    execute '
    create table s_grnplm_vd_rozn_ss_stg.t_stg_ft_txn_det_union (
      epk_id bigint,
      local_amt numeric,
      mcc_code varchar,
      merchant_id text,
      merchant_inn_num text,
      trx_direction varchar,
      evt_posted_dttm timestamp,
      day_part date,
      source_system varchar,
      external_id text
    )
    with (
      appendoptimized = true,
      orientation = column,
      compresslevel = 5
    )
    distributed by (epk_id)
    ';

    -- удаляем view, если существует
    execute 'drop view if exists s_grnplm_vd_rozn_ss_stg.v_stg_ft_txn_det_union';

    -- создаём или заменяем view
    execute '
    create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ft_txn_det_union as
      select
          epk_id,
          local_amt,
          mcc_code,
          merchant_id,
          merchant_inn_num,
          trx_direction,
          evt_posted_dttm,
          day_part,
          source_system,
          external_id
      from s_grnplm_vd_rozn_ss_stg.t_stg_ft_txn_det_union
    ';

    -- добавляем колонку (без проверки наличия)
    execute 'alter table s_grnplm_vd_rozn_ss_stg.t_stg_ft_dep_agrmnt_txn_det_union add column id_service text';

    -- удаляем view и создаём новый (в два execute)
    execute 'drop view if exists s_grnplm_vd_rozn_ss_stg.v_stg_ft_dep_agrmnt_txn_det_union';

    execute '
    create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ft_dep_agrmnt_txn_det_union as
      select
        acct_cod_id,
        acct_corr_gl_nbr,
        acct_main_gl_nbr,
        ctl_action,
        ctl_loading,
        ctl_validfrom,
        day_part,
        dep_agrmnt_dk,
        division_dk,
        epk_id,
        opcode,
        orderno,
        pmnt_doc_id,
        pmnt_doc_purpose_txt,
        pmnt_doc_total_amt,
        pmnt_payer_bank_cd,
        pmnt_payer_coa_num,
        pmnt_payer_inn,
        pmnt_payer_name,
        pmnt_receiver_bank_cd,
        pmnt_receiver_coa_num,
        pmnt_receiver_name,
        pmnt_receiver_tax_cd,
        tb_cd,
        txn_ccy,
        txn_ccy_amt,
        txn_chnl_type_name,
        txn_chnl_type_rk,
        txn_cod_id,
        txn_cod_type_name,
        txn_cod_type_rk,
        txn_dic_type_id,
        txn_dt,
        txn_oper_acct_type_cd,
        txn_pension_type_id,
        txn_pmt_reg_type_name,
        txn_pmt_reg_type_rk,
        txn_rub_amt,
        txn_state_cd,
        id_service
      from s_grnplm_vd_rozn_ss_stg.t_stg_ft_dep_agrmnt_txn_det_union
    ';

    return true;

end;
$$;

