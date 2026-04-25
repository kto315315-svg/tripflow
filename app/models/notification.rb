class Notification < ApplicationRecord
  belongs_to :user
  belongs_to :trip

  scope :unread, -> { where(read_at: nil) }
  scope :scheduled, -> { where.not(scheduled_at: nil).where(read_at: nil) }

  def read?
    read_at.present?
  end

  def mark_as_read!
    update(read_at: Time.current)
  end
end
