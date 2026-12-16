class Passager < ApplicationRecord
  has_many :bookings
  has_many :flights, through: :bookings

  validates :email, :name, presence: :true
end
