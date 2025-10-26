require 'rails_helper'

RSpec.describe RoomService do
  describe '.create!' do
    it 'creates room with sanitized name' do
      room = RoomService.create!(name: '  Room  ')
      expect(room.name).to eq('Room')
    end
  end

  describe '.find_or_create_by_name!' do
    it 'creates if missing' do
      expect { RoomService.find_or_create_by_name!('newroom') }.to change(Room, :count).by(1)
    end
  end

  describe '.list' do
    it 'returns rooms ordered' do
      r1 = create(:room)
      r2 = create(:room)
      expect(RoomService.list.first).to eq(r2)
    end
  end
end
