#!/bin/bash
source .venv/bin/activate

[ ! -f .env ] || export $(grep -v '^#' .env | xargs)

# Map Source variables to AWS CLI variables
export AWS_ACCESS_KEY_ID=${S3_SOURCE_ACCESS_KEY_ID}
export AWS_SECRET_ACCESS_KEY=${S3_SOURCE_SECRET_ACCESS_KEY}
export AWS_ENDPOINT_URL_S3=${S3_SOURCE_ENDPOINT}
export S3_SOURCE_BUCKET=${S3_SOURCE_BUCKET}
export S3_LOCAL_DIR=${S3_LOCAL_DIR}

echo "⬇️  Syncing from Source S3 ($S3_SOURCE_BUCKET) to Local (./download/$S3_LOCAL_DIR)..."
aws s3 sync s3://${S3_SOURCE_BUCKET} ./download/${S3_LOCAL_DIR}
