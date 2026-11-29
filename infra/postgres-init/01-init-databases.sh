#!/bin/sh
set -e

create_database() {
  service="$1"
  password_var="$2"

  case "$password_var" in
    IDENTITY_DB_PASSWORD) password="$IDENTITY_DB_PASSWORD" ;;
    INVENTORY_DB_PASSWORD) password="$INVENTORY_DB_PASSWORD" ;;
    SALES_DB_PASSWORD) password="$SALES_DB_PASSWORD" ;;
    MASTER_DATA_DB_PASSWORD) password="$MASTER_DATA_DB_PASSWORD" ;;
    REPORTING_DB_PASSWORD) password="$REPORTING_DB_PASSWORD" ;;
    PROCUREMENT_DB_PASSWORD) password="$PROCUREMENT_DB_PASSWORD" ;;
    FINANCE_DB_PASSWORD) password="$FINANCE_DB_PASSWORD" ;;
    *) password="" ;;
  esac

  if [ -z "$password" ]; then
    echo "Missing $password_var" >&2
    exit 1
  fi

  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" \
    --set=db_user="${service}_user" \
    --set=db_name="${service}_db" \
    --set=db_password="$password" <<-'EOSQL'
      CREATE USER :"db_user" WITH PASSWORD :'db_password';
      CREATE DATABASE :"db_name" OWNER :"db_user";
      GRANT ALL PRIVILEGES ON DATABASE :"db_name" TO :"db_user";
EOSQL
}

create_database identity IDENTITY_DB_PASSWORD
create_database inventory INVENTORY_DB_PASSWORD
create_database sales SALES_DB_PASSWORD
create_database master_data MASTER_DATA_DB_PASSWORD
create_database reporting REPORTING_DB_PASSWORD
create_database procurement PROCUREMENT_DB_PASSWORD
create_database finance FINANCE_DB_PASSWORD
