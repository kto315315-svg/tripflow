# Voyalog 引き継ぎ手順書

最終更新: 2026-04-24

---

## 1. プロジェクト概要

旅行の「計画 → 体験 → 振り返り」を一気通貫で管理するスマホ向けWebアプリ。

- **技術スタック**: Ruby on Rails 8.1 / Tailwind CSS / Hotwire(Turbo) / Devise / ActiveStorage / SQLite(開発) / PostgreSQL(本番)
- **デプロイ先**: Render.com（未完了）
- **デザイン**: ネイビー `#1B2A4A` / ゴールド `#C9A84C` / クリーム `#F4F1EB` / ブラウン `#8B7355`

---

## 2. 現在のDB構造

```
User
└── Trip (name, start_date, end_date, budget, pax, share_token)
    ├── Spot     (name, date, start_time, duration, category, cost, location_url)
    ├── Log      (title, body, date, location, amount, category) + has_many_attached :photos
    ├── Expense  (amount, category, memo)
    ├── ChecklistItem (content, category, done)
    └── Document (category, title, date, end_date, detail, memo)
```

---

## 3. 実装済みの画面・機能

| 機能 | 主なファイル |
|---|---|
| ログイン・登録（Devise） | `config/initializers/devise.rb` |
| Trip一覧・作成・編集・削除 | `trips_controller.rb` / `views/trips/` |
| Trip詳細（4タブ：Schedule/Log/Budget/Info） | `views/trips/show.html.erb` |
| Spot（予定）追加・編集・削除 | `spots_controller.rb` / `views/spots/` |
| Log（体験記録）追加・詳細・編集・削除・写真アップロード | `logs_controller.rb` / `views/logs/` |
| Expense（支出）追加・削除 | `expenses_controller.rb` |
| ChecklistItem（チェックリスト）追加・チェック・削除 | `checklist_items_controller.rb` |
| Document（フライト/ホテル/レンタカー）追加・削除 | `documents_controller.rb` / `views/documents/` |

### タブ切り替えの仕組み
- `trip_path(@trip, tab: "schedule")` のようにURLパラメータでタブを管理
- `show` アクションで全タブ分のデータをまとめてロード

---

## 4. 残りタスクと実装手順

### ⑫ 下部タブバーの実装（先にやること）

Timelineより先に実装する。全ページに影響するため `application.html.erb` に追加。

**変更ファイル**: `app/views/layouts/application.html.erb`

```erb
<%# 既存の <%= yield %> の直後に追加 %>

<nav class="fixed bottom-0 left-0 right-0 bg-white border-t border-[#EAE6DC] flex z-50">
  <%= link_to root_path,
    class: "flex-1 flex flex-col items-center py-2 #{controller_name == 'trips' ? 'text-[#1B2A4A]' : 'text-[#C4BFB5]'}" do %>
    <svg .../>  <%# 家アイコン %>
    <span class="text-xs mt-0.5">Trips</span>
  <% end %>

  <%= link_to timeline_path,
    class: "flex-1 flex flex-col items-center py-2 #{controller_name == 'timeline' ? 'text-[#1B2A4A]' : 'text-[#C4BFB5]'}" do %>
    <svg .../>  <%# リストアイコン %>
    <span class="text-xs mt-0.5">Timeline</span>
  <% end %>
</nav>

<%# タブバーの高さ分だけ下に余白を入れる %>
<div class="h-16"></div>
```

**ルート追加** (`config/routes.rb`):
```ruby
get "/timeline", to: "timeline#index", as: :timeline
```

**注意点**: タブバーが `fixed` なので `<body>` に `pb-16`（またはコンテンツ末尾に `<div class="h-16">` ）を追加しないと、ページ末尾のボタンがタブバーに隠れる。

---

### ⑪ Timeline画面（全旅行横断ログ一覧）

全旅行のログを時系列で一覧表示するページ。下部タブバーの「Timeline」タップで表示。

**① ルート追加** (`config/routes.rb`):
```ruby
get "/timeline", to: "timeline#index", as: :timeline
```

**② Controller作成** (`app/controllers/timeline_controller.rb`):
```ruby
class TimelineController < ApplicationController
  before_action :authenticate_user!

  def index
    # ログイン中ユーザーの全旅行のログを新しい日付順で取得
    @logs = Log
      .joins(:trip)
      .where(trips: { user_id: current_user.id })
      .includes(:photos, :trip)
      .order(date: :desc, created_at: :desc)
  end
end
```

**③ View作成** (`app/views/timeline/index.html.erb`):

```erb
<div class="min-h-screen bg-[#F4F1EB] pb-16">
  <div class="bg-white border-b border-[#EAE6DC] px-4 py-3">
    <h1 class="text-sm font-bold text-[#1B2A4A] text-center">Timeline</h1>
  </div>

  <div class="px-3 py-3">
    <% if @logs.any? %>
      <%# 年月でグループ化して表示 %>
      <% @logs.group_by { |l| l.date.strftime("%Y年%-m月") }.each do |month, logs| %>
        <p class="text-xs font-semibold text-[#8B7355] tracking-widest py-2">— <%= month %> —</p>
        <% logs.each do |log| %>
          <%= link_to trip_log_path(log.trip, log), class: "block mb-3" do %>
            <div class="bg-white rounded-2xl border border-[#EAE6DC] overflow-hidden">
              <%# 写真があれば先頭1枚を表示 %>
              <% if log.photos.attached? %>
                <%= image_tag log.photos.first, class: "w-full h-40 object-cover" %>
              <% end %>
              <div class="px-3 py-2.5">
                <p class="text-xs text-[#8B7355] mb-0.5">
                  <%= log.trip.name %> ・ <%= log.date.strftime("%-m月%-d日") %>
                </p>
                <p class="text-sm font-bold text-[#1B2A4A]"><%= log.title %></p>
                <% if log.body.present? %>
                  <p class="text-xs text-[#8B7355] mt-1 line-clamp-2"><%= log.body %></p>
                <% end %>
              </div>
            </div>
          <% end %>
        <% end %>
      <% end %>
    <% else %>
      <div class="text-center py-20">
        <p class="text-[#1B2A4A] font-bold text-sm mb-1">ログがまだありません</p>
        <p class="text-[#8B7355] text-xs">旅の体験を記録してみよう</p>
      </div>
    <% end %>
  </div>
</div>
```

---

### ⑬ 実行モード（Scheduleタブ内）

旅行当日（`Date.today` が `start_date〜end_date` の間）にScheduleタブを開くと、
今日の予定がチェックリスト形式で表示されるモード。

**実装方針**: 専用ページ（`live_trip_path`）はすでにルートが存在する。`TripsController#live` に実装する。

**① Spotに `completed` カラムを追加**:
```bash
bin/rails generate migration AddCompletedToSpots completed:boolean
bin/rails db:migrate
```

マイグレーションファイルに `default: false` を追加:
```ruby
add_column :spots, :completed, :boolean, default: false
```

**② `TripsController#live` を実装**:
```ruby
def live
  @today_spots = @trip.spots.where(date: Date.today).reorder(:start_time)
end
```

**③ View** (`app/views/trips/live.html.erb`):

```erb
<div class="min-h-screen bg-[#F4F1EB]">
  <div class="bg-white border-b border-[#EAE6DC] px-4 py-3 flex items-center justify-between">
    <%= link_to "← 戻る", trip_path(@trip, tab: "schedule"), class: "text-sm text-[#8B7355]" %>
    <h1 class="text-sm font-bold text-[#1B2A4A]">実行モード</h1>
    <p class="text-xs text-[#C9A84C] font-bold">TODAY</p>
  </div>

  <div class="px-3 py-4">
    <% @today_spots.each do |spot| %>
      <div class="bg-white rounded-xl border border-[#EAE6DC] px-4 py-3 mb-2 flex items-center gap-3">
        <%# チェックで completed を更新 %>
        <%= form_with url: toggle_trip_spot_path(@trip, spot), method: :patch do |f| %>
          <%= f.check_box :completed, checked: spot.completed,
            onchange: "this.form.submit()",
            class: "w-5 h-5 rounded accent-[#1B2A4A] cursor-pointer" %>
        <% end %>
        <div class="flex-1 <%= spot.completed? ? 'opacity-40' : '' %>">
          <p class="text-sm font-bold text-[#1B2A4A]"><%= spot.name %></p>
          <p class="text-xs text-[#8B7355]"><%= spot.start_time.strftime("%H:%M") %></p>
        </div>
      </div>
    <% end %>
  </div>
</div>
```

**④ toggleルートの追加** (`routes.rb`):
```ruby
resources :spots do
  member do
    patch :toggle
  end
end
```

**⑤ SpotsController に `toggle` アクション追加**:
```ruby
def toggle
  @spot.update(completed: !@spot.completed)
  redirect_to live_trip_path(@trip)
end
```

---

### ⑭ UIの全体調整

#### Trip一覧にカバー写真を追加

**① Tripモデルに添付を追加** (`app/models/trip.rb`):
```ruby
has_one_attached :cover_image
```

**② Tripのフォームに写真追加** (`views/trips/new.html.erb` と `edit.html.erb`):
```erb
<div>
  <label class="text-xs font-semibold text-[#8B7355] tracking-wider">カバー写真（任意）</label>
  <%= f.file_field :cover_image, accept: "image/*",
    class: "mt-1 w-full text-sm text-[#8B7355]" %>
</div>
```

**③ TripsController の `trip_params` に追加**:
```ruby
params.require(:trip).permit(:name, :start_date, :end_date, :budget, :pax, :cover_image)
```

**④ 一覧に表示** (`views/trips/index.html.erb`):
```erb
<% if trip.cover_image.attached? %>
  <%= image_tag trip.cover_image, class: "w-full h-32 object-cover rounded-t-2xl" %>
<% else %>
  <div class="w-full h-32 bg-[#EAE6DC] rounded-t-2xl flex items-center justify-center">
    <p class="text-[#C4BFB5] text-xs">写真なし</p>
  </div>
<% end %>
```

#### フラッシュメッセージの表示

`app/views/layouts/application.html.erb` の `<body>` 内 `<%= yield %>` の前に追加:

```erb
<% if notice %>
  <div class="fixed top-0 left-0 right-0 z-50 bg-[#1B2A4A] text-white text-xs text-center py-2 px-4">
    <%= notice %>
  </div>
<% end %>
<% if alert %>
  <div class="fixed top-0 left-0 right-0 z-50 bg-red-500 text-white text-xs text-center py-2 px-4">
    <%= alert %>
  </div>
<% end %>
```

---

### ⑮ Render.com デプロイ

#### 事前準備

**① `Gemfile` に PostgreSQL を追加**:
```ruby
group :production do
  gem "pg"
end
```

```bash
bundle install
```

**② `config/database.yml` の production 設定**:
```yaml
production:
  adapter: postgresql
  encoding: unicode
  url: <%= ENV["DATABASE_URL"] %>
```

**③ ActiveStorage の本番用ストレージ設定**

`config/storage.yml` に Render のディスクストレージを設定（無料プランの場合）:
```yaml
render:
  service: Disk
  root: /var/data/storage
```

`config/environments/production.rb`:
```ruby
config.active_storage.service = :render
```

**注意**: Render の無料プランはディスクが永続しない（再デプロイで消える）。
本番では AWS S3 か Cloudflare R2 の使用を推奨。

#### Render.com 設定手順

1. [render.com](https://render.com) でアカウント作成
2. **New → PostgreSQL** でDBを作成（Free プラン）
3. **New → Web Service** でRailsアプリを作成
   - Environment: `Ruby`
   - Build Command: `bundle install && bin/rails assets:precompile && bin/rails db:migrate`
   - Start Command: `bin/rails server -p $PORT -e production`
4. **Environment Variables** に以下を設定:
   - `DATABASE_URL`: PostgreSQLの接続URL（RenderのDBダッシュボードからコピー）
   - `SECRET_KEY_BASE`: `bin/rails secret` で生成した値
   - `RAILS_ENV`: `production`

---

## 5. 開発時の注意事項

- RuboCop の `Information` レベルの警告（`only: [...]` の括弧内スペースなど）は動作に影響しないため無視してよい
- `bin/rails server` でローカル起動、`localhost:3000` で確認
- タブ切り替えは `?tab=schedule` 等のURLパラメータで管理
- 全コントローラーで `authenticate_user!` + `current_user.trips.find` でセキュリティを担保
- Spotの `default_scope { order(:start_time) }` に注意。日付順で取得したい場合は `.reorder(:date, :start_time)` を使う
- Log の写真は `has_many_attached :photos` で複数添付。編集時は既存写真に追記される形（上書きではない）

---

## 6. 未実装・将来のv2機能（今回スコープ外）

- Map（Google Maps API連携 → 訪問地ピン表示）
- Insights（支出・訪問国の分析ダッシュボード）
- リアルタイム共同編集（Action Cable）
- PWA対応（オフライン動作）
