#!/bin/bash

set -e

echo "Initializing Greenplum singlenode..."

# Инициализация Greenplum в режиме singlenode
gpssh-exkeys -f /etc/gphosts
gpinitsystem -c /gpconfigs/gpinitsystem_singlenode -l /gpdata/initlog

echo "Greenplum initialization completed successfully"
