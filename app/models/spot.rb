class Spot < ApplicationRecord
  belongs_to :trip

  validates :name, presence: true
  validates :date, presence: true
  validates :start_time, presence: true
  validates :duration, presence: true, numericality: { greater_than: 0 }
  validates :category, presence: true

  # カテゴリーをenumで固定
  enum :category, {
    sightseeing: "観光",
    food: "食事",
    stay: "宿泊",
    transport: "移動",
    other: "その他"
  }

  # 開始時刻順に並べる
  default_scope { order(:start_time) }
end