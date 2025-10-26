require 'ostruct'

class MessageService
  def initialize(room, content, username = nil)
    @room = room
    @content = content
    @username = username || "Anonymous"
  end

  def create_and_broadcast
    message = @room.messages.create!(content: @content)
    
    message_data = {
      id: message.id,
      room_id: message.room_id,
      content: message.content,
      username: @username,
      created_at: message.created_at
    }
    
    ActionCable.server.broadcast("room_#{@room.id}_channel", message_data)
    
    message_data
  end
end