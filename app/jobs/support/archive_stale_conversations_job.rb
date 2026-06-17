module Support
  # Archives any conversation that has been open for more than a week.
  # Scheduled daily via sidekiq-cron (see config/schedule.yml).
  class ArchiveStaleConversationsJob < ApplicationJob
    queue_as :default

    def perform
      Conversation.active.where(created_at: ..Conversation::ARCHIVE_AFTER.ago).find_each(&:archive!)
    end
  end
end
