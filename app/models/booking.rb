class Booking < ApplicationRecord
  belongs_to :passager
  belongs_to :flight
end
