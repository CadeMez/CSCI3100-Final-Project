FactoryBot.define do
  factory :note do
    association :contact, strategy: :create
    association :author, factory: :user, strategy: :create
    body { 'A note' }

    transient do
      author_is_member { true }
    end

    after(:build) do |note, evaluator|
      if evaluator.author_is_member &&
          note.contact&.workspace&.persisted? &&
          note.author&.persisted? &&
          !Membership.exists?(user_id: note.author.id, workspace_id: note.contact.workspace_id)
        FactoryBot.create(
          :membership,
          user: note.author,
          workspace: note.contact.workspace,
          role: 'member'
        )
      end
    end
  end
end
