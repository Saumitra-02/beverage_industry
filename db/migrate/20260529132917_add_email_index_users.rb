class AddEmailIndexUsers < ActiveRecord::Migration[8.0]
  def up
    add_index :users, :email, name: "users_email_idx", if_not_exists: true
  end

  def down
    remove_index :users, name: "users_email_idx", if_exists: true
  end
end
