FactoryBot.define do
  factory :contact do
    association :workspace
    sequence(:name) { |number| "Contact #{number}" }
    sequence(:email) { |number| "contact#{number}@example.test" }
  end
end
