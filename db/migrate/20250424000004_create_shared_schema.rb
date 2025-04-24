class CreateSharedSchema < ActiveRecord::Migration[7.0]
  def up
    execute "CREATE SCHEMA shared"
    execute "ALTER TABLE accounts SET SCHEMA shared"
    execute "ALTER TABLE users SET SCHEMA shared"
  end

  def down
    execute "DROP SCHEMA shared CASCADE"
  end
end
