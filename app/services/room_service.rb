class RoomService
  def self.list
    Room.order(created_at: :desc)
  end

  def self.find_room(id)
    validate_id!(id)
    Room.find(id)
  end

  def self.create!(name:)
    dto = CreateRoomRequestDto.new(name: name)
    Room.create!(name: sanitize_name(dto.name))
  end

  def self.find_or_create_by_name!(name)
    dto = CreateRoomRequestDto.new(name: name)
    Room.find_or_create_by!(name: sanitize_name(dto.name))
  end

  def self.delete_room(id)
    validate_id!(id)
    Room.find(id).destroy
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

  private 
  def self.sanitize_name(name)
    name.strip
  end
end