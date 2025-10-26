class BaseRequestDto
  attr_reader :params

  def initialize(params)
    @params = params
    validate!
  end

  private

  def validate!
    raise NotImplementedError, "Subclasses must implement validate! method"
  end
end