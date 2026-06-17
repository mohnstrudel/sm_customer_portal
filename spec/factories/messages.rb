FactoryBot.define do
  factory :message do
    association :conversation
    role { "user" }
    content { "Hallo" }
  end
end
