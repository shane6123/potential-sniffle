#!/bin/bash

# Output file
OUTPUT_FILE="MASTER_README.md"

# Start fresh
echo "# 📚 Master Documentation" > $OUTPUT_FILE
echo "" >> $OUTPUT_FILE
echo "This file aggregates all documentation and cheat sheets in one place." >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE

# -----------------------------
# 1. Project Structure (Tree)
# -----------------------------
echo "## 📂 Project Structure" >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE
echo '```bash' >> $OUTPUT_FILE
# tree -I "node_modules|.git|*.sh|*.log|*.DS_Store|dist|build" >> $OUTPUT_FILE
# fallback:
find . -type d | sed 's/[^-][^\/]*\//   |/g;s/|\([^ ]\)/|-- \1/' >> $OUTPUT_FILE

echo '```' >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE

# -----------------------------
# 2. Table of Contents
# -----------------------------
echo "## 📑 Table of Contents" >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE

i=1
for file in $(find . -type f -name "*.md" ! -name "MASTER_README.md" | sort); do
  title=$(head -n 1 "$file" | sed 's/#\+ //')   # First heading as title
  [ -z "$title" ] && title=$(basename "$file")  # Fallback
  echo "$i. [$title]($file)" >> $OUTPUT_FILE
  i=$((i+1))
done

echo "" >> $OUTPUT_FILE

# -----------------------------
# 3. Detailed Sections
# -----------------------------
echo "## 📖 Detailed Content" >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE

for file in $(find . -type f -name "*.md" ! -name "MASTER_README.md" | sort); do
  title=$(head -n 1 "$file" | sed 's/#\+ //')
  [ -z "$title" ] && title=$(basename "$file")

  echo "---" >> $OUTPUT_FILE
  echo "" >> $OUTPUT_FILE
  echo "### 📘 $title" >> $OUTPUT_FILE
  echo "" >> $OUTPUT_FILE
  cat "$file" >> $OUTPUT_FILE
  echo "" >> $OUTPUT_FILE
done

echo "✅ MASTER_README.md generated successfully!"
