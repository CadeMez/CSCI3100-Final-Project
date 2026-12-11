FactoryBot.define do
  factory :workspace do
    sequence(:name) { |number| "Workspace #{number}" }
    association :owner, factory: :user
  end
end
