#!/bin/bash
set -euo pipefail

psql -v ON_ERROR_STOP=1 \
    --username "$POSTGRES_USER" \
    --dbname postgres \
    -v litellm_password="$LITELLM_POSTGRES_PASSWORD" \
    -v openwebui_password="$OPENWEBUI_POSTGRES_PASSWORD" <<'SQL'

CREATE ROLE litellm
    WITH LOGIN PASSWORD :'litellm_password';

CREATE DATABASE litellm
    OWNER litellm;

CREATE ROLE openwebui
    WITH LOGIN PASSWORD :'openwebui_password';

CREATE DATABASE openwebui
    OWNER openwebui;

REVOKE CONNECT ON DATABASE litellm FROM PUBLIC;
REVOKE CONNECT ON DATABASE openwebui FROM PUBLIC;

GRANT CONNECT ON DATABASE litellm TO litellm;
GRANT CONNECT ON DATABASE openwebui TO openwebui;

\connect openwebui

CREATE EXTENSION IF NOT EXISTS vector;

SQL
