require 'rails_helper'

RSpec.describe Event, type: :model do
  it 'is valid when its creator belongs to the workspace' do
    expect(FactoryBot.build(:event)).to be_valid
  end

  it 'requires a title and start and end times' do
    event = FactoryBot.build(:event, title: nil, starts_at: nil, ends_at: nil)

    expect(event).not_to be_valid
    expect(event.errors.attribute_names).to include(:title, :starts_at, :ends_at)
  end

  it 'requires the end time to be after the start time' do
    start_time = 2.days.from_now
    event = FactoryBot.build(:event, starts_at: start_time, ends_at: start_time)

    expect(event).not_to be_valid
    expect(event.errors[:ends_at]).to be_present
  end

  it 'requires the creator to belong to the workspace' do
    workspace = FactoryBot.create(:workspace)
    outsider = FactoryBot.create(:user)
    event = FactoryBot.build(
      :event,
      workspace: workspace,
      creator: outsider,
      creator_is_member: false
    )

    expect(event).not_to be_valid
    expect(event.errors[:creator]).to be_present
  end

  it 'defaults cancelled to false' do
    expect(Event.new.cancelled).to be(false)
  end

  describe '#cancel!' do
    it 'persists the cancelled state' do
      event = FactoryBot.create(:event)

      expect(event.cancel!).to be(true)
      expect(event.reload.cancelled).to be(true)
    end

    it 'does not cancel an invalid event' do
      event = FactoryBot.build(:event, title: nil)

      expect { event.cancel! }.to raise_error(ActiveRecord::RecordInvalid)
      expect(event.cancelled).to be(false)
    end
  end

  describe '.upcoming' do
    it 'returns future non-cancelled events ordered by start time' do
      later = FactoryBot.create(
        :event,
        starts_at: 3.days.from_now,
        ends_at: 3.days.from_now + 1.hour
      )
      earlier = FactoryBot.create(
        :event,
        starts_at: 2.days.from_now,
        ends_at: 2.days.from_now + 1.hour
      )
      FactoryBot.create(
        :event,
        starts_at: 1.day.ago,
        ends_at: 1.day.ago + 1.hour
      )
      FactoryBot.create(
        :event,
        starts_at: 4.days.from_now,
        ends_at: 4.days.from_now + 1.hour,
        cancelled: true
      )

      expect(Event.upcoming).to eq([earlier, later])
    end
  end
end
