class RoomService
  def self.list
    Room.order(created_at: :desc)
  end

  def self.find_room(id)
    Room.find(id)
  end

  def self.create!(name:)
    Room.create!(name: sanitize_name(name))
  end

  def self.find_or_create_by_name!(name)
    Room.find_or_create_by!(name: sanitize_name(name))
  end

  def self.delete_room(id)
    Room.find(id).destroy
  end

  private 
  def self.sanitize_name(name)
    name.strip
  end
end