#!/bin/bash
source .venv/bin/activate

[ ! -f .env ] || export $(grep -v '^#' .env | xargs)

# Map Target variables to AWS CLI variables
export AWS_ACCESS_KEY_ID=${S3_TARGET_ACCESS_KEY_ID}
export AWS_SECRET_ACCESS_KEY=${S3_TARGET_SECRET_ACCESS_KEY}
export AWS_ENDPOINT_URL_S3=${S3_TARGET_ENDPOINT}
export S3_TARGET_BUCKET=${S3_TARGET_BUCKET}
export S3_LOCAL_DIR=${S3_LOCAL_DIR}

echo "⬆️  Syncing from Local (./download/$S3_LOCAL_DIR) to Target S3 ($S3_TARGET_BUCKET)..."
aws s3 sync ./download/${S3_LOCAL_DIR} s3://${S3_TARGET_BUCKET}
