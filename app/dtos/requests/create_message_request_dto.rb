class CreateMessageRequestDto < BaseRequestDto
  attr_reader :content, :username

  def initialize(params)
    super(params)
  end

  private

  def validate!
    content_param = @params[:content]
    username_param = @params[:username]
    
    errors = []
    
    errors << "Content must be a string" unless content_param.is_a?(String)
    errors << "Username must be a string" unless username_param.is_a?(String) if username_param
    
    return raise ArgumentError, errors.join(', ') unless errors.empty?
    
    @content = content_param.strip
    errors << "Content is required" if @content.empty?
    errors << "Content must be at least 1 character" if @content.length < 1
    errors << "Content must not exceed 500 characters" if @content.length > 500

    if username_param
      @username = username_param.strip
      errors << "Username must be at least 1 character" if @username.empty?
      errors << "Username must not exceed 30 characters" if @username.length > 30
    else
      @username = "Anonymous"  
    end

    raise ArgumentError, errors.join(', ') unless errors.empty?
  end
end