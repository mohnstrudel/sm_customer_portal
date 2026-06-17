class Customer < ApplicationRecord
  has_many :sessions, dependent: :destroy
  has_many :conversations, dependent: :destroy

  normalizes :email, with: ->(email) { email.to_s.strip.downcase }

  validates :email, presence: true, uniqueness: true

  def self.find_or_create_for_email!(email)
    find_or_create_by!(email: email.to_s.strip.downcase)
  end
end
