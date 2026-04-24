#!/bin/bash
 
# キャラ切り替えスクリプト - Voyalog
# 使い方: ./switch.sh [キャラ名]
# 例: ./switch.sh eng
 
PERSONA_DIR=".claude/personas"
 
show_usage() {
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "  Voyalog キャラ切り替え"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "使い方: ./switch.sh [キャラ名]"
  echo ""
  echo "キャラ一覧:"
  echo "  pm       → PMキャラ（タスク整理・優先順位）"
  echo "  arch     → アーキテクトキャラ（設計・DB）"
  echo "  eng      → エンジニアキャラ（Rails実装）"
  echo "  qa       → QAキャラ（テスト・セキュリティ）"
  echo "  market   → マーケターキャラ（コピー・LP）"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
}
 
switch_persona() {
  local persona_file="$PERSONA_DIR/$1.md"
 
  if [ ! -f "$persona_file" ]; then
    echo "❌ エラー: $persona_file が見つかりません"
    echo "   .claude/personas/ フォルダにファイルがあるか確認してください"
    exit 1
  fi
 
  local content=$(cat "$persona_file")
 
  # OSに応じてクリップボードにコピー
  if command -v pbcopy &> /dev/null; then
    # macOS
    echo "$content" | pbcopy
    echo "✅ [$2] キャラをクリップボードにコピーしました！"
    echo ""
    echo "👉 Claude Codeに貼り付けてEnterを押してください（Cmd+V）"
  elif command -v xclip &> /dev/null; then
    # Linux (xclip)
    echo "$content" | xclip -selection clipboard
    echo "✅ [$2] キャラをクリップボードにコピーしました！（Ctrl+V で貼り付け）"
  elif command -v xsel &> /dev/null; then
    # Linux (xsel)
    echo "$content" | xsel --clipboard --input
    echo "✅ [$2] キャラをクリップボードにコピーしました！（Ctrl+V で貼り付け）"
  else
    # クリップボードが使えない場合は内容を表示
    echo "📋 [$2] キャラの内容をコピーしてClaude Codeに貼り付けてください："
    echo "---"
    echo "$content"
    echo "---"
  fi
}
 
# 引数チェック
case "$1" in
  pm)
    switch_persona "pm" "PM"
    ;;
  arch)
    switch_persona "architect" "アーキテクト"
    ;;
  eng)
    switch_persona "engineer" "エンジニア"
    ;;
  qa)
    switch_persona "qa" "QA"
    ;;
  market)
    switch_persona "marketer" "マーケター"
    ;;
  *)
    show_usage
    ;;
esac