require 'rails_helper'

RSpec.describe Message, type: :model do
  let(:room) { create(:room) }

  it 'is valid with valid attributes' do
    message = build(:message, room: room)
    expect(message).to be_valid
  end

  it 'is invalid without content' do
    message = build(:message, content: nil)
    expect(message).not_to be_valid
  end

  it 'is invalid with content shorter than 1 character' do
    message = build(:message, content: '')
    expect(message).not_to be_valid
  end

  it 'is invalid with content longer than 500 characters' do
    message = build(:message, content: 'a' * 501)
    expect(message).not_to be_valid
  end

  it 'belongs to a room' do
    message = create(:message, room: room)
    expect(message.room).to eq(room)
  end
end