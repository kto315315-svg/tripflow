class Document < ApplicationRecord
  belongs_to :trip

  validates :title, presence: true
  validates :category, presence: true

  enum :category, {
    flight: "flight",
    hotel: "hotel",
    car_rental: "car_rental",
    other: "other"
  }

  default_scope { order(:date, :created_at) }
end
