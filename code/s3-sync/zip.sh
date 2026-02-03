# Ensure we run from the script's directory so relative paths work
cd "$(dirname "$0")"

[ ! -f .env ] || export $(grep -v '^#' .env | xargs)

LOCAL_DIR=./download/${S3_LOCAL_DIR:-hrms}
DATETIME=$(date +"%Y%m%d-%H%M%S")
ZIP_NAME=$(basename ${LOCAL_DIR})-${DATETIME}.zip
OUTPUT_FILE="./dist/${ZIP_NAME}"

# Create dist directory if it doesn't exist
mkdir -p dist

rm -f "${OUTPUT_FILE}"
echo "📦 Zipping ${LOCAL_DIR} to ${OUTPUT_FILE}..."
zip -q -r "${OUTPUT_FILE}" "${LOCAL_DIR}"