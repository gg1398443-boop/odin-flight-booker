class Airport < ApplicationRecord
  has_many :departing_flights, class_name: "Flight", dependent: :destroy, foreign_key: "departure_id"
  has_many :arriving_flights, class_name: "Flight", dependent: :destroy, foreign_key: "arrival_id"

  validates :code, presence: true, uniqueness: true
end
