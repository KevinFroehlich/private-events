class AttendancesController < ApplicationController
  def new
   @attendance = Attendance.new
  end
  def create
    @attendance = Attendance.new(attendance_params)
    if @attendance.save
      flash[:notice] = "Attendance has been successfully booked!"
      redirect_to events_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @attendance = Attendance.find(params[:id])
    @attendance.destroy
    flash[:notice] = "Attendance has been successfully deleted!"
    redirect_to events_path
  end

  private
  def attendance_params
    params.expect({ attendance: [ :attendee_id, :attended_event_id ] })
  end
end
