class Log < ApplicationRecord
  belongs_to :trip

  validates :title, presence: true
  validates :date, presence: true

  has_many_attached :photos

  enum :category, {
    sightseeing: "観光",
    food: "食事",
    activity: "アクティビティ",
    stay: "宿泊",
    other: "その他"
  }

  default_scope { order(date: :asc) }
end