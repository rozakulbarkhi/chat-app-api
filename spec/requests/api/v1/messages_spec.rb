require 'rails_helper'

RSpec.describe 'Messages API', type: :request do
  let(:room) { create(:room) }

  describe 'POST /api/v1/rooms/:room_id/messages' do
    let(:valid_params) { { content: 'Hello, world!' } }
    let(:valid_params_with_username) { { content: 'Hello, world!', username: 'TestUser' } }
    let(:invalid_params) { { content: '' } }

    it 'creates a new message successfully with default username' do
      expect {
        post "/api/v1/rooms/#{room.id}/messages", params: valid_params
      }.to change(Message, :count).by(1)

      expect(response).to have_http_status(:success)
      json_response = JSON.parse(response.body)
      expect(json_response['success']).to be true
      expect(json_response['message']).to eq('Message created successfully')
      expect(json_response['data']['content']).to eq('Hello, world!')
      expect(json_response['data']['room_id']).to eq(room.id)
      expect(json_response['data']['username']).to eq('Anonymous')  # Default username
    end

    it 'creates a new message successfully with provided username' do
      expect {
        post "/api/v1/rooms/#{room.id}/messages", params: valid_params_with_username
      }.to change(Message, :count).by(1)

      expect(response).to have_http_status(:success)
      json_response = JSON.parse(response.body)
      expect(json_response['success']).to be true
      expect(json_response['message']).to eq('Message created successfully')
      expect(json_response['data']['content']).to eq('Hello, world!')
      expect(json_response['data']['username']).to eq('TestUser')
      expect(json_response['data']['room_id']).to eq(room.id)
    end

    it 'returns error for invalid content (empty string)' do
      post "/api/v1/rooms/#{room.id}/messages", params: invalid_params

      expect(response).to have_http_status(:unprocessable_content)
      json_response = JSON.parse(response.body)
      expect(json_response['success']).to be false
    end

    it 'returns error for non-existent room' do
      post '/api/v1/rooms/999999/messages', params: valid_params

      expect(response).to have_http_status(:not_found)
      json_response = JSON.parse(response.body)
      expect(json_response['success']).to be false
      expect(json_response['message']).to eq('Room not found')
    end
  end
end