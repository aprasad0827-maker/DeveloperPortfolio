#!/bin/bash
# Author: Aayush Prasad | Roll No: 2601730344
# Description: Creates a timestamped compressed backup of a target folder.

if [ "$#" -lt 1 ] || [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="${1%/}"
if [ -z "${SOURCE_DIR}" ]; then
    SOURCE_DIR="/"
fi

if [ ! -d "${SOURCE_DIR}" ]; then
    echo "Error: Folder '${SOURCE_DIR}' does not exist." >&2
    exit 1
fi

BACKUP_ROOT="${HOME}/DeveloperPortfolio_Backups"
TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
LOG_TIME="$(date '+%Y-%m-%d %H:%M:%S')"
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_ROOT}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_ROOT}/backup.log"

if ! mkdir -p "${BACKUP_ROOT}"; then
    echo "Error: Failed to create backup directory '${BACKUP_ROOT}'." >&2
    exit 1
fi

ABS_SOURCE="$(cd "${SOURCE_DIR}" && pwd)"
PARENT_DIR="$(dirname "${ABS_SOURCE}")"
TARGET_NAME="$(basename "${ABS_SOURCE}")"

if tar -czf "${ARCHIVE_PATH}" -C "${PARENT_DIR}" "${TARGET_NAME}"; then
    ARCHIVE_SIZE="$(du -h "${ARCHIVE_PATH}" | awk '{print $1}')"
    echo "Backup successful: ${ARCHIVE_PATH} (Size: ${ARCHIVE_SIZE})"
    echo "[${LOG_TIME}] SUCCESS | Source: ${ABS_SOURCE} | Archive: ${ARCHIVE_NAME} | Size: ${ARCHIVE_SIZE}" >> "${LOG_FILE}"
else
    echo "Error: Failed to create backup for '${ABS_SOURCE}'." >&2
    echo "[${LOG_TIME}] FAILED  | Source: ${ABS_SOURCE}" >> "${LOG_FILE}"
    exit 1
fi
