class Conversation < ApplicationRecord
  belongs_to :customer
  has_many :messages, dependent: :destroy

  enum :status, { active: "active", archived: "archived" }, default: "active"

  ARCHIVE_AFTER = 1.week

  scope :recent, -> { order(updated_at: :desc) }

  # The customer's current open conversation (≤1 active, enforced by a partial
  # unique index), creating one on first use.
  def self.current_for(customer)
    customer.conversations.active.first || customer.conversations.create!
  end

  # Archive the current chat and open a fresh one.
  def self.start_new_for(customer)
    customer.conversations.active.each(&:archive!)
    customer.conversations.create!
  end

  def archive!
    update!(status: "archived", archived_at: Time.current)
  end
end
