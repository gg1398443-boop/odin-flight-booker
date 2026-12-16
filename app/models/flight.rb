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

  def self.search(search)
    if search
      find(:all, :conditions => ['name LIKE ?', "%#{search}%"])
    else
      find(:all)
    end
  end
end
