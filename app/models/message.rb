class Message < ApplicationRecord
  belongs_to :conversation

  enum :role, { user: "user", assistant: "assistant" }

  validates :content, presence: true
  validate :conversation_open, on: :create

  private

  def conversation_open
    errors.add(:base, :conversation_archived) if conversation&.archived?
  end
end
