#!/bin/bash
#
# Get the Current Database Role
#

. ~/.bash_profile

sqlplus -s /  as sysdba <<EOF
WHENEVER SQLERROR EXIT FAILURE;
SET FEEDBACK OFF
SET HEADING OFF
SET PAGES 0

SELECT database_role
FROM   v\$database;

EOF