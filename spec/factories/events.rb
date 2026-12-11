FactoryBot.define do
  factory :event do
    association :workspace, strategy: :create
    association :creator, factory: :user, strategy: :create
    sequence(:title) { |number| "Event #{number}" }
    starts_at { 2.days.from_now }
    ends_at { 2.days.from_now + 1.hour }

    transient do
      creator_is_member { true }
    end

    after(:build) do |event, evaluator|
      if evaluator.creator_is_member &&
          event.workspace&.persisted? &&
          event.creator&.persisted? &&
          !Membership.exists?(user_id: event.creator.id, workspace_id: event.workspace.id)
        FactoryBot.create(
          :membership,
          user: event.creator,
          workspace: event.workspace,
          role: 'member'
        )
      end
    end
  end
end
