class SendTripReminderJob < ApplicationJob
  queue_as :default

  def perform
    # 明日出発の旅行を対象に通知を作成
    tomorrow = Date.tomorrow
    trips = Trip.where(start_date: tomorrow)

    trips.each do |trip|
      # まだ通知が作成されていない場合のみ作成
      unless Notification.exists?(trip: trip, title: "旅行のお知らせ")
        Notification.create!(
          user: trip.user,
          trip: trip,
          title: "旅行のお知らせ",
          message: "明日 #{trip.start_date.strftime('%-m月%-d日')} から #{trip.name} が始まります！",
          scheduled_at: Time.current
        )
      end
    end
  end
end
