FactoryBot.define do
  factory :follow_up do
    association :contact, strategy: :create
    association :author, factory: :user, strategy: :create
    sequence(:description) { |number| "Follow-up #{number}" }
    due_on { Date.current + 1.day }

    transient do
      author_is_member { true }
    end

    after(:build) do |follow_up, evaluator|
      if evaluator.author_is_member &&
          follow_up.contact&.workspace&.persisted? &&
          follow_up.author&.persisted? &&
          !Membership.exists?(
            user_id: follow_up.author.id,
            workspace_id: follow_up.contact.workspace_id
          )
        FactoryBot.create(
          :membership,
          user: follow_up.author,
          workspace: follow_up.contact.workspace,
          role: 'member'
        )
      end
    end
  end
end
