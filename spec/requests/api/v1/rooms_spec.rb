require 'rails_helper'

RSpec.describe 'Api::V1::Rooms', type: :request do
  it 'lists rooms' do
    create_list(:room, 2)
    get '/api/v1/rooms'
    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body).size).to eq(2)
  end

  it 'creates room' do
    post '/api/v1/rooms', params: { room: { name: 'test' } }
    expect(response).to have_http_status(:created)
    expect(JSON.parse(response.body)['name']).to eq('test')
  end

  it 'shows room' do
    room = create(:room)
    get "/api/v1/rooms/#{room.id}"
    expect(response).to have_http_status(:ok)
  end

  it 'deletes room' do
    room = create(:room)
    delete "/api/v1/rooms/#{room.id}"
    expect(response).to have_http_status(:no_content)
  end
end
