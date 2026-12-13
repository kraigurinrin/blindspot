#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 3 ]; then
  echo "Usage: $0 <package-file-path> <package-filename> <filebin-bin-name>" >&2
  exit 2
fi

PACKAGE_FILE="$1"
PACKAGE_NAME="$2"
FILEBIN_BIN="$3"
CURL_CMD="${CURL_BIN:-curl}"

if [ ! -f "$PACKAGE_FILE" ] || [ ! -s "$PACKAGE_FILE" ]; then
  echo "ERROR: Package file is missing or empty: $PACKAGE_FILE" >&2
  exit 1
fi

write_output() {
  local key="$1"
  local value="$2"
  if [ -n "${GITHUB_OUTPUT:-}" ]; then
    printf '%s=%s\n' "$key" "$value" >> "$GITHUB_OUTPUT"
  fi
}

FILEBIN_URL="https://filebin.net/${FILEBIN_BIN}/${PACKAGE_NAME}"
FILEBIN_ERROR=""

# Step A: Primary upload to Filebin.net
for attempt in 1 2 3; do
  BODY_FILE=$(mktemp)
  HTTP_CODE=$("$CURL_CMD" -sS -o "$BODY_FILE" -w "%{http_code}" \
    -X POST \
    -H "Content-Type: application/octet-stream" \
    --data-binary "@${PACKAGE_FILE}" \
    "$FILEBIN_URL" 2>"${BODY_FILE}.err" || echo "000")

  if [ "$HTTP_CODE" -ge 200 ] 2>/dev/null && [ "$HTTP_CODE" -lt 300 ] 2>/dev/null; then
    rm -f "$BODY_FILE" "${BODY_FILE}.err"
    echo "Uploaded to Filebin: $FILEBIN_URL (HTTP $HTTP_CODE)"
    write_output "provider" "filebin"
    write_output "download_url" "$FILEBIN_URL"
    write_output "filebin_error" ""
    exit 0
  fi

  ERR_DETAIL=$(tr '\n' ' ' < "${BODY_FILE}.err" | head -c 200)
  rm -f "$BODY_FILE" "${BODY_FILE}.err"

  if [ "$HTTP_CODE" = "507" ]; then
    FILEBIN_ERROR="HTTP 507 Insufficient Storage"
    echo "Filebin failed with $FILEBIN_ERROR; falling back to Sendit.sh."
    break
  elif [ "$HTTP_CODE" -ge 400 ] 2>/dev/null && [ "$HTTP_CODE" -lt 500 ] 2>/dev/null; then
    FILEBIN_ERROR="HTTP ${HTTP_CODE} Client Error"
    echo "Filebin failed with $FILEBIN_ERROR; falling back to Sendit.sh."
    break
  else
    FILEBIN_ERROR="HTTP ${HTTP_CODE}${ERR_DETAIL:+ (${ERR_DETAIL})}"
    echo "Filebin attempt ${attempt}/3 failed: $FILEBIN_ERROR"
    if [ "$attempt" -lt 3 ]; then
      sleep $((attempt * 2))
    fi
  fi
done

# Step B: Automatic fallback to Sendit.sh
SENDIT_URL=""
SENDIT_ERROR=""

for attempt in 1 2; do
  BODY_FILE=$(mktemp)
  HTTP_CODE=$("$CURL_CMD" -sS -o "$BODY_FILE" -w "%{http_code}" \
    -T "$PACKAGE_FILE" \
    "https://sendit.sh" 2>"${BODY_FILE}.err" || echo "000")

  if [ "$HTTP_CODE" -ge 200 ] 2>/dev/null && [ "$HTTP_CODE" -lt 300 ] 2>/dev/null; then
    EXTRACTED_URL=$(grep -Eo 'https://[^[:space:]"'\''<>]+' "$BODY_FILE" | head -n1 || true)
    rm -f "$BODY_FILE" "${BODY_FILE}.err"
    if [ -n "$EXTRACTED_URL" ]; then
      SENDIT_URL="$EXTRACTED_URL"
      echo "Uploaded to Sendit.sh fallback: $SENDIT_URL (HTTP $HTTP_CODE)"
      write_output "provider" "sendit"
      write_output "download_url" "$SENDIT_URL"
      write_output "filebin_error" "$FILEBIN_ERROR"
      exit 0
    fi
    SENDIT_ERROR="HTTP ${HTTP_CODE} but response contained no valid https:// URL"
    echo "Sendit.sh attempt ${attempt}/2 failed: $SENDIT_ERROR"
  else
    ERR_DETAIL=$(tr '\n' ' ' < "${BODY_FILE}.err" | head -c 200)
    rm -f "$BODY_FILE" "${BODY_FILE}.err"
    SENDIT_ERROR="HTTP ${HTTP_CODE}${ERR_DETAIL:+ (${ERR_DETAIL})}"
    echo "Sendit.sh attempt ${attempt}/2 failed: $SENDIT_ERROR"
  fi

  if [ "$attempt" -lt 2 ]; then
    sleep 2
  fi
done

echo "ERROR: Both Filebin (${FILEBIN_ERROR}) and Sendit.sh (${SENDIT_ERROR}) failed for ${PACKAGE_NAME}." >&2
write_output "provider" "failed"
write_output "download_url" ""
write_output "filebin_error" "$FILEBIN_ERROR"
exit 1
