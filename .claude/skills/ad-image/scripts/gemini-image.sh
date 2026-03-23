#!/bin/bash
# gemini-image.sh — Generate an image via Gemini API
# Usage: bash gemini-image.sh <settings_file> <output_path> <prompt>
#
# The API key is read from the settings file and never printed to stdout.
# All progress/error messages go to stderr so they show in the console
# but the command itself stays clean.

set -euo pipefail

SETTINGS_FILE="$1"
OUTPUT_PATH="$2"
PROMPT="$3"

# --- Read settings ---
if [ ! -f "$SETTINGS_FILE" ]; then
  echo "ERROR: Settings file not found: $SETTINGS_FILE" >&2
  echo "Run the ad-image skill setup first." >&2
  exit 1
fi

# Extract API key and model from YAML frontmatter
API_KEY=$(sed -n 's/^gemini_api_key:[[:space:]]*//p' "$SETTINGS_FILE" | tr -d '[:space:]')
MODEL=$(sed -n 's/^gemini_model:[[:space:]]*//p' "$SETTINGS_FILE" | tr -d '[:space:]')

if [ -z "$API_KEY" ]; then
  echo "ERROR: No gemini_api_key found in $SETTINGS_FILE" >&2
  exit 1
fi

if [ -z "$MODEL" ]; then
  MODEL="gemini-2.5-flash-image"
  echo "No model specified, defaulting to $MODEL" >&2
fi

# --- Ensure output directory exists ---
mkdir -p "$(dirname "$OUTPUT_PATH")"

# --- Build JSON payload ---
# Use python3 to properly escape the prompt for JSON
JSON_PAYLOAD=$(python3 -c "
import json, sys
prompt = sys.argv[1]
payload = {
    'contents': [{'parts': [{'text': prompt}]}],
    'generationConfig': {'responseModalities': ['image', 'text']}
}
print(json.dumps(payload))
" "$PROMPT")

# --- Call Gemini API ---
echo "Generating image with $MODEL..." >&2

HTTP_RESPONSE=$(curl -s -w "\n%{http_code}" \
  "https://generativelanguage.googleapis.com/v1beta/models/${MODEL}:generateContent?key=${API_KEY}" \
  -H "Content-Type: application/json" \
  -d "$JSON_PAYLOAD")

# Split response body and HTTP status code
HTTP_BODY=$(echo "$HTTP_RESPONSE" | sed '$d')
HTTP_STATUS=$(echo "$HTTP_RESPONSE" | tail -1)

# --- Handle errors ---
if [ "$HTTP_STATUS" -ne 200 ]; then
  echo "ERROR: Gemini API returned HTTP $HTTP_STATUS" >&2

  # Check if it's a model-not-available error and try fallback
  FALLBACK_MODEL="gemini-2.5-flash-image"
  if [ "$MODEL" != "$FALLBACK_MODEL" ]; then
    echo "Retrying with fallback model: $FALLBACK_MODEL..." >&2
    HTTP_RESPONSE=$(curl -s -w "\n%{http_code}" \
      "https://generativelanguage.googleapis.com/v1beta/models/${FALLBACK_MODEL}:generateContent?key=${API_KEY}" \
      -H "Content-Type: application/json" \
      -d "$JSON_PAYLOAD")

    HTTP_BODY=$(echo "$HTTP_RESPONSE" | sed '$d')
    HTTP_STATUS=$(echo "$HTTP_RESPONSE" | tail -1)

    if [ "$HTTP_STATUS" -ne 200 ]; then
      echo "ERROR: Fallback also failed with HTTP $HTTP_STATUS" >&2
      echo "$HTTP_BODY" >&2
      exit 1
    fi
    echo "Fallback model succeeded. Consider updating your settings." >&2
  else
    echo "$HTTP_BODY" >&2
    exit 1
  fi
fi

# --- Extract and save image ---
python3 -c "
import sys, json, base64

data = json.loads(sys.argv[1])
parts = data.get('candidates', [{}])[0].get('content', {}).get('parts', [])
for part in parts:
    if 'inlineData' in part:
        img_data = base64.b64decode(part['inlineData']['data'])
        with open(sys.argv[2], 'wb') as f:
            f.write(img_data)
        print(f'OK: saved {len(img_data)} bytes', file=sys.stderr)
        sys.exit(0)
print('ERROR: No image data in response', file=sys.stderr)
sys.exit(1)
" "$HTTP_BODY" "$OUTPUT_PATH"

# --- Verify output ---
if [ -f "$OUTPUT_PATH" ] && [ "$(wc -c < "$OUTPUT_PATH")" -gt 1024 ]; then
  echo "✅ Image saved: $OUTPUT_PATH" >&2
else
  echo "ERROR: Image file is missing or too small" >&2
  exit 1
fi
