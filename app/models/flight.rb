class Flight < ApplicationRecord
  belongs_to :departure, class_name: "Airport"
  belongs_to :arrival, class_name: "Airport"
  validates :duration, presence: true
  validates :datetime, presence: true

  validate :departure_cannot_equal_arrival

  def departure_cannot_equal_arrival
    if departure.id == arrival.id
      errors.add(:arrival, "can't be equal to departure")
    end
  end

  def self.filter(filters)
    where(
      filters
        .map {|column_name, filter| "#{column_name} like #{filter}" }
        .join(' AND '),
    )
  end

  def self.display_duration(duration)
    seconds = duration
    minutes = seconds/60
    hours = minutes/60
    return "#{hours}h #{minutes - hours*60}m #{seconds - hours*60**2 - (minutes - hours*60)*60}s"
  end
end
