class Passager < ApplicationRecord
  has_and_belongs_to_many :bookings
  has_many :flights, through: :bookings

  validates :email, :name, presence: :true
end
