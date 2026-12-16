class AddContactInfoToPassagers < ActiveRecord::Migration[8.1]
  def change
    add_column :passagers, :email, :string
    add_column :passagers, :name, :string
  end
end
