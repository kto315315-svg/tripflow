class ChecklistItem < ApplicationRecord
  belongs_to :trip

  validates :content, presence: true

  # デフォルトはfalse（未チェック）
  attribute :done, :boolean, default: false
end
