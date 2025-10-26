require 'rails_helper'

RSpec.describe CreateRoomRequestDto do
  describe '#initialize' do
    it 'accepts valid parameters' do
      params = { name: 'Valid Room Name' }
      dto = CreateRoomRequestDto.new(params)
      
      expect(dto.name).to eq('Valid Room Name')
    end

    it 'strips whitespace from name' do
      params = { name: '  room with spaces  ' }
      dto = CreateRoomRequestDto.new(params)
      
      expect(dto.name).to eq('room with spaces')
    end

    it 'raises error when name is not a string' do
      params = { name: 123 }
      
      expect { 
        CreateRoomRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Name must be a string/)
    end

    it 'raises error when name is nil' do
      params = { name: nil }
      
      expect { 
        CreateRoomRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Name must be a string/)
    end

    it 'raises error when name is empty' do
      params = { name: '' }
      
      expect { 
        CreateRoomRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Name is required/)
    end

    it 'raises error when name is less than 1 character after stripping' do
      params = { name: '  ' }
      
      expect { 
        CreateRoomRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Name is required/)
    end

    it 'raises error when name exceeds 50 characters' do
      params = { name: 'a' * 51 }
      
      expect { 
        CreateRoomRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Name must not exceed 50 characters/)
    end
  end
end