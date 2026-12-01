class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    @attendance = Attendance.new
  end
end
