class Flight < ApplicationRecord
  belongs_to :departure, class_name: "Airport", presence: true
  belongs_to :arrival, class_name: "Airport", presence: true
  validates :duration, null: false
  validates :datetime, null: false

  validate :departure_cannot_equal_arrival

  def departure_cannot_equal_arrival
    if departure.id == arrival.id
      errors.add(:arrival, "can't be equal to departure")
    end
  end
end
