# S3 Sync Tool

A toolkit for syncing files between S3-compatible storage services. Downloads files from a source S3 bucket using AWS CLI and uploads them to a target S3 bucket using Bun's S3 client.

## Features

- 📥 **Download from source S3** - Sync files from AWS S3 to local directory
- ⬆️ **Upload to target S3** - Upload files to any S3-compatible storage (with duplicate checking)
- 📦 **Zip utility** - Create compressed archives of synced files

## Prerequisites

- [Bun](https://bun.sh/) (v1.3+)
- [AWS CLI](https://aws.amazon.com/cli/) (v2)
- Python 3 with `venv` (for AWS CLI virtual environment)

## Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd <project-directory>
   ```

2. Install dependencies:
   ```bash
   bun install
   ```

3. Set up Python virtual environment for AWS CLI:
   ```bash
   python3 -m venv .venv
   source .venv/bin/activate
   pip install awscli
   ```

4. Configure environment variables:
   ```bash
   cp .env.example .env
   ```
   Edit `.env` and fill in your S3 credentials (see [Configuration](#configuration)).

## Configuration

Create a `.env` file based on `.env.example`:

```env
# ===================
# Source S3 (AWS CLI)
# ===================
AWS_ENDPOINT_URL_S3=https://your-source-endpoint.com
AWS_ACCESS_KEY_ID=your_source_access_key
AWS_SECRET_ACCESS_KEY=your_source_secret_key
S3_SOURCE_BUCKET=hrms

# ===================
# Target S3 (Bun)
# ===================
S3_TARGET_ACCESS_KEY_ID=your_target_access_key
S3_TARGET_SECRET_ACCESS_KEY=your_target_secret_key
S3_TARGET_BUCKET=your_target_bucket
S3_TARGET_ENDPOINT=https://your-s3-endpoint.com

# ===================
# Local Settings
# ===================
S3_LOCAL_DIR=download_dir
```

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `S3_SOURCE_BUCKET` | Source bucket name for download | `hrms` |
| `S3_TARGET_BUCKET` | Target bucket name for upload | *required* |
| `S3_LOCAL_DIR` | Local directory for synced files | `download_dir` |
| `AWS_*` | AWS CLI credentials for source S3 | *required* |
| `S3_TARGET_*` | Bun S3 client credentials for target | *required* |

## Usage

### 1. Download files from source S3

Sync files from the source S3 bucket to local in `./download/{S3_LOCAL_DIR}` directory:

```bash
bash sync.sh
```

### 2. Upload files to target S3

Upload local files to target S3 bucket with duplicate checking:

```bash
bun run sync-with-checks.js
```

This script:
- Scans all files in `bucket_download` directory
- Checks if each file already exists in target S3
- Only uploads files that don't exist (skips duplicates)
- Shows progress with ✅ (exists) or ⬆️ (uploading) indicators

### 3. Create a zip archive

Package the synced files into a zip archive:

```bash
bash zip.sh
```

This creates `{S3_LOCAL_DIR}.zip` in the current directory.

## Project Structure

```
.
├── download/            # Downloaded files from source S3
├── sync.sh              # Downloads files from source S3
├── sync-with-checks.js  # Uploads files to target S3 (with checks)
├── zip.sh               # Creates zip archive
├── .env.example         # Environment variables template
├── .env                 # Your configuration (gitignored)
```

## Scripts Reference

| Script | Description |
|--------|-------------|
| `sync.sh` | Downloads from source S3 bucket to `./download/{S3_LOCAL_DIR}` using AWS CLI |
| `sync-with-checks.js` | Uploads `./download/{S3_LOCAL_DIR}` to target S3 with existence checks |
| `check-env.js` | Validates that all required environment variables are set |
| `zip.sh` | Creates zip archive from `./download/{S3_LOCAL_DIR}` directory |

## License

MIT
