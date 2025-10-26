class CreateRoomRequestDto < BaseRequestDto
  attr_reader :name

  def initialize(params)
    super(params)
  end

  private

  def validate!
    name_param = params[:name]
    
    errors = []
    errors << "Name must be a string" unless name_param.is_a?(String)
    return raise ArgumentError, errors.join(', ') unless errors.empty?
    
    @name = name_param.strip
    errors << "Name is required" if @name.empty?
    errors << "Name must be at least 1 character" if @name.length < 1
    errors << "Name must not exceed 255 characters" if @name.length > 255

    raise ArgumentError, errors.join(', ') unless errors.empty?
  end
end