require 'rails_helper'

RSpec.describe Workspace, type: :model do
  it 'belongs to its owner' do
    workspace = FactoryBot.build(:workspace)

    expect(workspace.owner).to be_a(User)
  end
end
