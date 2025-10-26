module Api
  module V1
    class MessagesController < ApiController
      before_action :load_room_by_params
      rescue_from ArgumentError, with: :handle_argument_error

      def create
        message_dto = CreateMessageRequestDto.new(message_params)
        message_service = MessageService.new(@room, message_dto.content, message_dto.username)
        message_data = message_service.create_and_broadcast
        
        render json: ApiResponseDto.success("Message created successfully", message_data)
      end

      private

      def load_room_by_params
        @room = Room.find(params[:room_id])
      rescue ActiveRecord::RecordNotFound
        render json: ApiResponseDto.error("Room not found", nil), status: :not_found
      end

      def handle_argument_error(exception)
        render json: ApiResponseDto.error("Invalid input parameters", { errors: [exception.message] }), status: :unprocessable_content
      end

      def message_params
        params.permit(:content, :username)
      end
    end
  end
end
