# Voyalog - CLAUDE.md

## プロジェクト概要
旅行の計画→体験→振り返りを一気通貫で管理するスマホ向けWebアプリ。
Ruby on Rails + Hotwire/Stimulus + Tailwind CSS で構築。

## 開発方針
- 「AIに作らせる」ではなく「AIに教わりながら作る」
- コードの説明と理由を必ずセットで伝える
- 質問・問題形式を適度に混ぜて学びを促す

## 技術スタック
- Ruby on Rails 8.x
- Hotwire / Stimulus（JSはこれで統一）
- Tailwind CSS（インラインクラスで記述）
- Devise（認証）
- ActiveStorage（写真アップロード）
- PostgreSQL（本番）/ SQLite（開発）
- デプロイ先: Render.com（無料枠）

## デザインシステム
- アプリ名: Voyalog
- メインカラー: ネイビー #1B2A4A
- アクセント: ゴールド #C9A84C
- 背景: クリーム #F4F1EB
- テキスト: ブラウン #8B7355
- スマホファースト（width: 300px基準）
- 言語: 日本語UIで統一

## 画面構成（確定）

### 下部タブバー
- Trips（旅行一覧）
- Timeline（全旅行横断ログ）
- Map（将来実装）
- Insights（将来実装）

### Trip詳細（4タブ）
- Schedule: タイムライン管理 + 旅行当日は実行モードに切替
- Log: 写真付き体験記録（日付・場所・金額・カテゴリ）
- Budget: 支出管理・カテゴリ別集計・日別集計・割り勘
- Info: フライト・ホテル・レンタカー・持ち物リスト管理

## DB設計（確定）
User
└── Trip
├── Spot（スケジュール）
├── Log（体験記録）
├── Expense（支出）
├── ChecklistItem（持ち物・予約）
└── Document（フライト・ホテル情報）


## コーディングルール
- コマンドは必ず bundle exec をつけて実行
- rails generate後は routes.rb の余分な行を必ず削除
- ビューはTailwindインラインクラスのみ
- 英語セクションラベルは使わない（日本語統一）
- コントローラーには必ず authorize_trip! を入れる

## 現在の進捗
- [x] Devise認証・Userモデル
- [x] Tripモデル・CRUD・一覧・詳細・編集画面
- [x] Spotモデル・タイムライン画面・追加・編集
- [x] Expenseモデル・予算管理画面
- [x] ChecklistItemモデル・持ち物画面
- [x] Trip詳細を4タブ構成に変更（Schedule / Log / Budget / Info）
- [x] Logモデル・体験記録CRUD・写真アップロード（ActiveStorage）
- [x] Documentモデル（Infoタブ内 フライト/ホテル/レンタカー管理）
- [x] Timeline画面（全旅行横断ログ一覧）
- [x] 下部タブバー（Trips / Timeline）
- [x] 実行モード（Scheduleタブ内）
- [x] UIの全体調整（カバー写真・フラッシュ等）
- [x] Render.com デプロイ


## 将来のv2機能（今回は対象外）
- Map（Googleマップ連携）
- Insights（支出・訪問国分析）
- リアルタイム共同編集
- PWA対応（オフライン）