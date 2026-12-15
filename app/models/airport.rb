class Airport < ApplicationRecord
  has_many :flights, dependent: :destroy

  validates :code, presence: true, uniqueness: true
end
