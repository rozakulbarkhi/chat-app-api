class ApiResponseDto
  def self.success(message = "Success", data = nil)
    {
      success: true,
      message: message,
      data: data
    }
  end

  def self.error(message = "Error", data = nil, status: :unprocessable_entity)
    {
      success: false,
      message: message,
      data: data
    }
  end
end