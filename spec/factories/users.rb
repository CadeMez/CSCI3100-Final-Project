FactoryBot.define do
  factory :user do
    sequence(:email) { |number| "user#{number}@example.test" }
    password { 'Password123!' }
  end
end
