class CreateJoinTablePassagersBookings < ActiveRecord::Migration[8.1]
  def change
    create_join_table :passagers, :bookings do |t|
      # t.index [:passager_id, :booking_id]
      # t.index [:booking_id, :passager_id]
    end
  end
end
