#!/bin/bash
# Refresh the page's copy of the default workbook, then open the dashboard.
# Browsers let a double-clicked page load a script beside it, but not an Excel file.
cd "$(dirname "$0")" || exit 1
workbook="data/pa_statistics.xlsx"
copy="data/pa_statistics.js"

if [ ! -f "$workbook" ]; then
  echo "Cannot find $workbook. Put the workbook there and try again."
  exit 1
fi

# Write to a temporary file first, so the page never reads a half-written copy.
printf 'window.DEFAULT_COPY = { saved: %s, data: "%s" };\n' \
  "$(stat -f %m "$workbook")" "$(base64 -i "$workbook" | tr -d '\n')" > "$copy.tmp" &&
  mv "$copy.tmp" "$copy" && open dashboard.html
