FactoryBot.define do
  factory :message do
    room
    content { "Test message content" }
  end
end