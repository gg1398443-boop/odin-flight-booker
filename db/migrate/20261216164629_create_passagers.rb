class CreatePassagers < ActiveRecord::Migration[8.1]
  def change
    create_table :passagers do |t|
      t.timestamps
    end
  end
end
