class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :username
      t.date :date_of_birth
      t.string :email

      t.timestamps
    end
  end
end
