#!/bin/bash
[ ! -f .env ] || export $(grep -v '^#' .env | xargs)

LOCAL_DIR=./download/${S3_LOCAL_DIR:-hrms}
DATETIME=$(date +"%Y%m%d-%H%M%S")
ZIP_NAME=$(basename ${LOCAL_DIR})-${DATETIME}.zip

rm -f ${ZIP_NAME}
zip -q -r dist/${ZIP_NAME} ${LOCAL_DIR}