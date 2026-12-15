class Airport < ApplicationRecord
  has_many :flights, dependent: :destroy, foreign_key: "departure_id"

  validates :code, presence: true, uniqueness: true
end
