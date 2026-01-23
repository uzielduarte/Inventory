class CreateCustomers < ActiveRecord::Migration[8.1]
  def change
    create_table :customers do |t|
      t.string :first_name
      t.string :last_name_paternal
      t.string :last_name_maternal
      t.text :address
      t.date :birth_date

      t.timestamps
    end
  end
end
