module Api
  module V1
    class ShiftsController < ApplicationController
      def index
        shifts = Shift.all
        render json: shifts
      end

      def show
        shift = Shift.find(params[:id])
        render json: shift
      end

      def create
        shift = Shift.new(shift_params)
        if shift.save
          render json: shift, status: :created
        else
          render json: { errors: shift.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        shift = Shift.find(params[:id])
        if shift.update(shift_params)
          render json: shift
        else
          render json: { errors: shift.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        shift = Shift.find(params[:id])
        shift.destroy
        head :no_content
      end

      private

      def shift_params
        params.require(:shift).permit(:date, :start_time, :end_time, :user_id)
      end
    end
  end
end
