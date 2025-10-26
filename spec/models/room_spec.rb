require 'rails_helper'

RSpec.describe Room, type: :model do
  it 'valid with unique name' do
    expect(build(:room)).to be_valid
  end

  it 'invalid without name' do
    room = build(:room, name: nil)
    expect(room).not_to be_valid
  end

  it 'enforces uniqueness' do
    create(:room, name: 'unique-room')
    expect(build(:room, name: 'unique-room')).not_to be_valid
  end
end
