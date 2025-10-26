require 'rails_helper'

RSpec.describe 'Api::V1::Rooms', type: :request do
  it 'lists rooms' do
    create_list(:room, 2)
    get '/api/v1/rooms'
    expect(response).to have_http_status(:ok)
    response_body = JSON.parse(response.body)
    expect(response_body['success']).to be true
    expect(response_body['data'].size).to eq(2)
  end

  it 'creates room' do
    post '/api/v1/rooms', params: { room: { name: 'test' } }
    expect(response).to have_http_status(:created)
    response_body = JSON.parse(response.body)
    expect(response_body['success']).to be true
    expect(response_body['data']['name']).to eq('test')
  end

  it 'returns error when creating room with array name' do
    post '/api/v1/rooms', params: { room: { name: [] } }, as: :json
    expect(response).to have_http_status(:unprocessable_content)
    response_body = JSON.parse(response.body)
    expect(response_body['success']).to be false
    expect(response_body['data']['errors']).to include('Name must be a string')
  end

  it 'shows room' do
    room = create(:room)
    get "/api/v1/rooms/#{room.id}"
    expect(response).to have_http_status(:ok)
    response_body = JSON.parse(response.body)
    expect(response_body['success']).to be true
    expect(response_body['data']['name']).to eq(room.name)
  end

  it 'deletes room' do
    room = create(:room)
    delete "/api/v1/rooms/#{room.id}"
    expect(response).to have_http_status(:ok)
    response_body = JSON.parse(response.body)
    expect(response_body['success']).to be true
    expect(response_body['message']).to eq('Room deleted successfully')
  end
end
