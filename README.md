# Voyalog

旅行の「計画 → 体験 → 振り返り」を一気通貫で管理するスマホ向けWebアプリ。

## 🚀 機能

- **旅行管理**: 旅行の作成・編集・削除
- **スケジュール管理**: スポット（予定）の追加・管理
- **体験記録**: ログ投稿・写真アップロード
- **予算管理**: 支出記録・割り勘機能
- **チェックリスト**: 旅行準備のチェック項目
- **ドキュメント管理**: フライト・ホテル・レンタカー情報
- **Timeline**: 全旅行のログを時系列で閲覧
- **共有機能**: 旅行しおりの共有

## 🛠️ 技術スタック

- **Backend**: Ruby on Rails 8.1
- **Frontend**: Tailwind CSS, Hotwire(Turbo)
- **Authentication**: Devise
- **File Upload**: ActiveStorage
- **Database**: SQLite(開発) / PostgreSQL(本番)
- **Deployment**: Render.com

## 🎨 デザイン

- **Primary**: ネイビー `#1B2A4A`
- **Secondary**: ゴールド `#C9A84C`
- **Background**: クリーム `#F4F1EB`
- **Text**: ブラウン `#8B7355`

## 📱 使い方

### 旅行の作成
1. トップページから「+ 新規旅行」をタップ
2. 旅行名・日程・人数・予算を入力
3. 割り勘機能をON/OFF（任意）
4. カバー写真をアップロード（任意）

### スケジュールの管理
- Scheduleタブでスポット（予定）を追加
- 日時・場所・カテゴリ・費用を設定

### 体験の記録
- Logタブで体験を記録
- 写真を複数枚アップロード可能
- Timelineで全旅行のログを時系列閲覧

### 予算の管理
- Budgetタブで支出を記録
- カテゴリ別・割り勘表示
- 予算残高のリアルタイム確認

## 🏃‍♂️ 開発環境のセットアップ

### 必要条件
- Ruby 3.3.11
- Node.js
- Yarn

### インストール手順
1. リポジトリをクローン
   ```bash
   git clone <repository-url>
   cd tripflow
   ```

2. 依存関係のインストール
   ```bash
   bundle install
   yarn install
   ```

3. データベースのセットアップ
   ```bash
   bin/rails db:create
   bin/rails db:migrate
   bin/rails db:seeds
   ```

4. アセットのコンパイル
   ```bash
   bin/rails tailwindcss:build
   ```

5. サーバーの起動
   ```bash
   bin/rails server
   ```

6. ブラウザでアクセス
   ```
   http://localhost:3000
   ```

## 📋 テスト

```bash
bin/rails test
```

## 🚀 デプロイ

### Render.comへのデプロイ

1. **Render.comアカウント作成**
   - https://render.com にアクセスしてアカウントを作成

2. **GitHubリポジトリ接続**
   - Renderダッシュボードで「New +」→「Web Service」
   - GitHubリポジトリを接続

3. **環境設定**
   ```bash
   # 環境変数設定
   RAILS_MASTER_KEY=<your-master-key>
   DATABASE_URL=<postgresql-url>
   AWS_ACCESS_KEY_ID=<your-aws-key>
   AWS_SECRET_ACCESS_KEY=<your-aws-secret>
   AWS_REGION=us-east-1
   S3_BUCKET_NAME=<your-bucket-name>
   ```

4. **ビルド設定**
   - **Build Command**: `./bin/deploy`
   - **Start Command**: `bundle exec rails server -b 0.0.0.0 -p $PORT`

5. **データベース設定**
   - RenderでPostgreSQLデータベースを作成
   - DATABASE_URLをWebサービスに設定

## 📱 PWA機能

アプリをホーム画面に追加してネイティブアプリのように使用できます。

- iOS Safari: 共有ボタン →「ホーム画面に追加」
- Android Chrome: メニュー →「ホーム画面に追加」

## 🔔 通知機能

旅行開始前日に自動でリマインダー通知が届きます。

## 🚀 デプロイ

Render.comへのデプロイ設定は `config/deploy.yml` に記載。

## 📖 詳細ドキュメント

- [HANDOVER.md](HANDOVER.md) - 引き継ぎ手順書
- [CLAUDE.md](CLAUDE.md) - AI支援開発履歴
