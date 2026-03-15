#!/bin/bash
# export.sh — 将 Markdown 综述导出为 Word (.docx) 和 PDF
# 用法: bash export.sh <input.md> [output_basename]
# 例如: bash export.sh review.md AI教育综述

set -e

INPUT="$1"
BASENAME="${2:-$(basename "$INPUT" .md)}"
DIR="$(dirname "$INPUT")"
OUTDIR="${DIR}"

if [ -z "$INPUT" ] || [ ! -f "$INPUT" ]; then
  echo "错误：请提供有效的 Markdown 文件路径"
  echo "用法: bash export.sh <input.md> [输出文件名（不含扩展名）]"
  exit 1
fi

DOCX_OUT="${OUTDIR}/${BASENAME}.docx"
PDF_OUT="${OUTDIR}/${BASENAME}.pdf"
HTML_TMP="${OUTDIR}/.tmp_${BASENAME}.html"

CSS_DIR="$(dirname "$0")"
CSS_FILE="${CSS_DIR}/academic_cn.css"

echo "=== 文献综述导出 ==="
echo "输入文件: $INPUT"
echo "输出目录: $OUTDIR"
echo ""

# ── Step 1: 生成 Word (.docx) ──────────────────────────────────────────────
echo "→ 生成 Word 文档..."
pandoc "$INPUT" \
  -o "$DOCX_OUT" \
  --from markdown \
  --to docx \
  -V lang=zh-CN \
  --toc \
  --toc-depth=3 \
  2>&1

echo "✓ Word 文档已生成: $DOCX_OUT"

# ── Step 2: 生成 PDF（Markdown → HTML → PDF）──────────────────────────────
echo "→ 生成 PDF 文档..."

# 先用 pandoc 转 HTML（内嵌 CSS，支持中文）
pandoc "$INPUT" \
  -o "$HTML_TMP" \
  --from markdown \
  --to html5 \
  --standalone \
  --metadata title="文献综述" \
  --css "$CSS_FILE" \
  -V lang=zh-CN \
  2>&1

# 再用 weasyprint 将 HTML 转 PDF（使用 homebrew python3，确保库路径正确）
PYTHON_BIN="/opt/homebrew/bin/python3"
if [ ! -f "$PYTHON_BIN" ]; then
  PYTHON_BIN="python3"
fi
"$PYTHON_BIN" -m weasyprint "$HTML_TMP" "$PDF_OUT" 2>&1

# 清理临时 HTML
rm -f "$HTML_TMP"

echo "✓ PDF 文档已生成: $PDF_OUT"

echo ""
echo "=== 导出完成 ==="
echo "  Word: $DOCX_OUT"
echo "  PDF:  $PDF_OUT"
