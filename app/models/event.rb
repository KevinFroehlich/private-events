class Event < ApplicationRecord
  scope :past, -> { where("event_date < ?", Date.current) }
  scope :future, -> { where("event_date > ?", Date.current) }

  belongs_to :creator, class_name: "User"
  has_many :attendances, foreign_key: :attended_event_id
  has_many :attendees, through: :attendances

  enum :status, { public: 0, private: 1 }, prefix: true
end
