require 'rails_helper'

RSpec.describe CreateMessageRequestDto do
  describe '#initialize' do
    it 'accepts valid parameters with content only' do
      params = { content: 'Valid message content' }
      dto = CreateMessageRequestDto.new(params)
      
      expect(dto.content).to eq('Valid message content')
      expect(dto.username).to eq('Anonymous')  # Default username
    end

    it 'accepts valid parameters with content and username' do
      params = { content: 'Valid message content', username: 'TestUser' }
      dto = CreateMessageRequestDto.new(params)
      
      expect(dto.content).to eq('Valid message content')
      expect(dto.username).to eq('TestUser')
    end

    it 'strips whitespace from content and username' do
      params = { content: '  message with spaces  ', username: '  user with spaces  ' }
      dto = CreateMessageRequestDto.new(params)
      
      expect(dto.content).to eq('message with spaces')
      expect(dto.username).to eq('user with spaces')
    end

    it 'raises error when content is not a string' do
      params = { content: 123 }
      
      expect { 
        CreateMessageRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Content must be a string/)
    end

    it 'raises error when username is not a string' do
      params = { content: 'Valid content', username: 123 }
      
      expect { 
        CreateMessageRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Username must be a string/)
    end

    it 'raises error when content is nil' do
      params = { content: nil }
      
      expect { 
        CreateMessageRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Content must be a string/)
    end

    it 'uses default username when username is nil' do
      params = { content: 'Valid content', username: nil }
      dto = CreateMessageRequestDto.new(params)
      
      expect(dto.content).to eq('Valid content')
      expect(dto.username).to eq('Anonymous')
    end

    it 'raises error when content is empty' do
      params = { content: '', username: 'ValidUser' }
      
      expect { 
        CreateMessageRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Content is required/)
    end

    it 'raises error when content is less than 1 character after stripping' do
      params = { content: '  ', username: 'ValidUser' }
      
      expect { 
        CreateMessageRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Content is required/)
    end

    it 'raises error when content exceeds 500 characters' do
      params = { content: 'a' * 501, username: 'ValidUser' }
      
      expect { 
        CreateMessageRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Content must not exceed 500 characters/)
    end

    it 'raises error when username is empty' do
      params = { content: 'Valid content', username: '' }
      
      expect { 
        CreateMessageRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Username must be at least 1 character/)
    end

    it 'raises error when username exceeds 30 characters' do
      params = { content: 'Valid content', username: 'a' * 31 }
      
      expect { 
        CreateMessageRequestDto.new(params) 
      }.to raise_error(ArgumentError, /Username must not exceed 30 characters/)
    end
  end
end