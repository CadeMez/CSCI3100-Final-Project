FactoryBot.define do
  factory :invitation do
    association :event, strategy: :create
    association :user, factory: :user, strategy: :create

    transient do
      user_is_member { true }
    end

    after(:build) do |invitation, evaluator|
      if evaluator.user_is_member &&
          invitation.event&.workspace&.persisted? &&
          invitation.user&.persisted? &&
          !Membership.exists?(
            user_id: invitation.user.id,
            workspace_id: invitation.event.workspace_id
          )
        FactoryBot.create(
          :membership,
          user: invitation.user,
          workspace: invitation.event.workspace,
          role: 'member'
        )
      end
    end
  end
end
