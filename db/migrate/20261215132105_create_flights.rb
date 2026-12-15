class CreateFlights < ActiveRecord::Migration[8.1]
  def change
    create_table :flights do |t|
      t.belongs_to :departure, null: false, foreign_key: false
      t.belongs_to :arrival, null: false, foreign_key: false
      t.datetime :datetime
      t.integer :duration

      t.timestamps
    end
  end
end
