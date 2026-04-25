#!/bin/bash

PERSONA_DIR=".claude/personas"

show_usage() {
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "  Voyalog キャラ切り替え"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "使い方: ./switch.sh [キャラ名]"
  echo ""
  echo "  pm       → PMキャラ"
  echo "  arch     → アーキテクトキャラ"
  echo "  eng      → エンジニアキャラ"
  echo "  qa       → QAキャラ"
  echo "  market   → マーケターキャラ"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
}

switch_persona() {
  local persona_file="$PERSONA_DIR/$1.md"

  if [ ! -f "$persona_file" ]; then
    echo "❌ エラー: $persona_file が見つかりません"
    exit 1
  fi

  cat "$persona_file" | pbcopy
  echo "✅ [$2] キャラをクリップボードにコピーしました！"
  echo "👉 Claude Codeに貼り付けてEnterを押してください（Cmd+V）"
}

case "$1" in
  pm)     switch_persona "pm" "PM" ;;
  arch)   switch_persona "architect" "アーキテクト" ;;
  eng)    switch_persona "engineer" "エンジニア" ;;
  qa)     switch_persona "qa" "QA" ;;
  market) switch_persona "marketer" "マーケター" ;;
  *)      show_usage ;;
esac
