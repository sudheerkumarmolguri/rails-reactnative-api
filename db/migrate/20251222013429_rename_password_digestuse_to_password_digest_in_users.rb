class RenamePasswordDigestuseToPasswordDigestInUsers < ActiveRecord::Migration[7.1]
  def change
    rename_column :users, :password_digestuse, :password_digest

  end
end
