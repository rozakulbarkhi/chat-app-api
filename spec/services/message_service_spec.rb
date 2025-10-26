require 'rails_helper'

RSpec.describe MessageService do
  let(:room) { create(:room) }

  describe '#create_and_broadcast' do
    it 'creates a message in the room' do
      expect {
        MessageService.new(room, 'Test message content').create_and_broadcast
      }.to change { room.reload.messages.count }.by(1)
    end

    it 'returns formatted message data with username' do
      result = MessageService.new(room, 'Test message content').create_and_broadcast
      expect(result).to be_a(Hash)
      expect(result[:id]).to be_present
      expect(result[:room_id]).to eq(room.id)
      expect(result[:content]).to eq('Test message content')
      expect(result[:username]).to eq('Anonymous')  # Default username
      expect(result[:created_at]).to be_present
    end

    it 'broadcasts the message to the correct channel' do
      expect(ActionCable.server).to receive(:broadcast).with("room_#{room.id}_channel", anything)
      MessageService.new(room, 'Test message content').create_and_broadcast
    end

    it 'saves the message with correct attributes' do
      result = MessageService.new(room, 'Test message content').create_and_broadcast
      expect(result[:room_id]).to eq(room.id)
      expect(result[:content]).to eq('Test message content')
    end
  end
end