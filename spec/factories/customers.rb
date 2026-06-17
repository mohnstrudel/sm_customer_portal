FactoryBot.define do
  factory :customer do
    sequence(:email) { |n| "kunde#{n}@example.com" }
  end
end
