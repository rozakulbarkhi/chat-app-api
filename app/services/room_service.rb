class RoomService
  def self.list
    Rails.cache.fetch('rooms_list', expires_in: 1.hour) do
      Room.order(created_at: :desc)
    end
  end

  def self.find_room(id)
    validate_id!(id)
    Rails.cache.fetch("room_#{id}", expires_in: 30.minutes) do
      Room.find(id)
    end
  end

  def self.create!(name:)
    dto = CreateRoomRequestDto.new(name: name)
    room = Room.create!(name: sanitize_name(dto.name))
    
    Rails.cache.delete('rooms_list')
    
    room
  end

  def self.find_or_create_by_name!(name)
    dto = CreateRoomRequestDto.new(name: name)
    room = Room.find_or_create_by!(name: sanitize_name(dto.name))
    
    Rails.cache.delete('rooms_list') unless room.persisted?
    
    room
  end

  def self.delete_room(id)
    validate_id!(id)
    room = Room.find(id)
    room_id = room.id
    room.destroy
    
    Rails.cache.delete("room_#{room_id}")
    Rails.cache.delete('rooms_list')
  end

  private 
  def self.sanitize_name(name)
    name.strip
  end

  def self.validate_id!(id)
    unless id.is_a?(String) || id.is_a?(Integer)
      raise ArgumentError, "ID must be a string or integer"
    end
  end
end