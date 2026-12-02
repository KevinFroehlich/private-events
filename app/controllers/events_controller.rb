class EventsController < ApplicationController
  before_action :authenticate_user!, only: [ :create, :new ]
  before_action :set_event, only: %i[ show edit update destroy ]
  def index
    @events = Event.all
    @attendance = Attendance.new
  end

  def new
    @event = Event.new
  end
  def create
    @event = current_user.created_events.build(event_params)
      if @event.save
        flash[:notice] = "Event successfully created!"
        redirect_to @event
      else
        render :new, status: :unprocessable_entity
      end
  end
  def show
  end

  def edit
  end

  def update
     if @event.update(event_params)
        flash[:notice] = "Event successfully updated!"
        redirect_to @event
     else
        render :new, status: :unprocessable_entity
     end
  end
  def destroy
    @event.destroy
    redirect_to events_path
  end

  private
  def event_params
    params.expect(event: [ :event_date, :event_location, :creator_id, :status ])
  end

  def set_event
    @event = Event.find(params[:id])
  end
end
