require 'rails_helper'

RSpec.describe RoomService do
  describe '.create!' do
    it 'creates room with sanitized name' do
      room = RoomService.create!(name: '  Room  ')
      expect(room.name).to eq('Room')
    end

    it 'raises error when name is not a string' do
      expect { 
        RoomService.create!(name: 123) 
      }.to raise_error(ArgumentError, /Name must be a string/)
    end
  end

  describe '.find_room' do
    it 'finds room with valid ID' do
      room = create(:room)
      found_room = RoomService.find_room(room.id)
      expect(found_room.id).to eq(room.id)
    end

    it 'raises error when ID is not a string or integer' do
      expect { 
        RoomService.find_room([]) 
      }.to raise_error(ArgumentError, /ID must be a string or integer/)
    end
  end

  describe '.find_or_create_by_name!' do
    it 'creates if missing' do
      expect { RoomService.find_or_create_by_name!('newroom') }.to change(Room, :count).by(1)
    end

    it 'raises error when name is not a string' do
      expect { 
        RoomService.find_or_create_by_name!(123) 
      }.to raise_error(ArgumentError, /Name must be a string/)
    end
  end

  describe '.delete_room' do
    it 'deletes room with valid ID' do
      room = create(:room)
      expect { 
        RoomService.delete_room(room.id) 
      }.to change(Room, :count).by(-1)
    end

    it 'raises error when ID is not a string or integer' do
      expect { 
        RoomService.delete_room({}) 
      }.to raise_error(ArgumentError, /ID must be a string or integer/)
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
