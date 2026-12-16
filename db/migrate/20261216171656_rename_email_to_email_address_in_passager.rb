class RenameEmailToEmailAddressInPassager < ActiveRecord::Migration[8.1]
  def change
    rename_column :passagers, :email, :email_Address
  end
end
