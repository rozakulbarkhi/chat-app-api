module Api
  module V1
    class RoomsController < ApplicationController
      before_action :load_room, only: %i[show destroy]

      def index
        render json: RoomService.list.as_json(only: %i[id name created_at])
      end

      def show
        render json: @room.as_json(only: %i[id name created_at])
      end

      def create
        room = RoomService.create!(name: room_params[:name])
        render json: room.as_json(only: %i[id name created_at]), status: :created
      rescue ActiveRecord::RecordInvalid => e
        render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
      end

      def destroy
        RoomService.delete_room(@room.id)
        head :no_content
      end

      private

      def load_room
        @room = RoomService.find_room(params[:id])
      end

      def room_params
        params.require(:room).permit(:name)
      end
    end
  end
end