class Expense < ApplicationRecord
  belongs_to :trip

  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :category, presence: true

  enum :category, {
    food: "food",
    transport: "transport",
    stay: "stay",
    souvenir: "souvenir",
    other: "other"
  }
end
