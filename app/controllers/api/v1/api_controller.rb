module Api
  module V1
    class ApiController < ApplicationController
      private

      def load_room_by_id
        @room = Room.find(params[:room_id] || params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: ApiResponseDto.error("Room not found", nil), status: :not_found
      end
    end
  end
end