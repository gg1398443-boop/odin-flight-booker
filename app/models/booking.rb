class Booking < ApplicationRecord
  has_and_belongs_to_many :passagers # its not a belongs_to, its a has_many_and_belongs_to_many relation.
  belongs_to :flight

  accepts_nested_attributes_for :passager
end
