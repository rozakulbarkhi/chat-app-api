module Api
  module V1
    class RoomsController < ApiController
      before_action :load_room_by_service, only: [:show]
      before_action :load_room_by_id, only: [:destroy]
      rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

      def index
        rooms = RoomService.list
        render json: ApiResponseDto.success("Rooms retrieved successfully", rooms.as_json(only: %i[id name created_at]))
      end

      def show
        render json: ApiResponseDto.success("Room retrieved successfully", @room.as_json(only: %i[id name created_at]))
      end

      def create
        room = RoomService.create!(name: room_params[:name])
        render json: ApiResponseDto.success("Room created successfully", room.as_json(only: %i[id name created_at])), status: :created
      rescue ActiveRecord::RecordInvalid => e
        render json: ApiResponseDto.error("Failed to create room", { errors: e.record.errors.full_messages }), status: :unprocessable_content
      rescue ArgumentError => e
        render json: ApiResponseDto.error("Invalid input parameters", { errors: [e.message] }), status: :unprocessable_content
      end

      def destroy
        RoomService.delete_room(@room.id)
        render json: ApiResponseDto.success("Room deleted successfully", nil), status: :ok
      end

      private

      def load_room_by_service
        @room = RoomService.find_room(params[:id])
      end

      def record_not_found
        render json: ApiResponseDto.error("Record not found", nil), status: :not_found
      end

      def room_params
        params.require(:room).permit(:name)
      end
    end
  end
end