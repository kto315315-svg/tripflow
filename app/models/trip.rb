class Trip < ApplicationRecord
  belongs_to :user

  # 関連
  has_many :spots, dependent: :destroy
  has_many :expenses, dependent: :destroy
  has_many :checklist_items, dependent: :destroy
  has_many :logs, dependent: :destroy
  has_many :documents, dependent: :destroy
  has_many :notifications, dependent: :destroy
  has_one_attached :cover_photo

  # バリデーション
  validates :name, presence: true
  validates :start_date, presence: true
  validates :end_date, presence: true
  validates :budget, presence: true, numericality: { greater_than: 0 }
  validates :pax, presence: true, numericality: { greater_than: 0 }

  # share_tokenを自動生成
  before_create :set_share_token

  # 予算関連のメソッド
  def total_spent
    expenses.sum(:amount)
  end

  def remaining_budget
    budget - total_spent
  end

  def budget_percentage
    return 0 if budget.zero?
    (total_spent.to_f / budget * 100).round
  end

  private

  def set_share_token
    self.share_token = SecureRandom.urlsafe_base64(8)
  end
end
