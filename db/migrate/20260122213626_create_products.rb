class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name
      t.decimal :cost
      t.integer :stock
      t.decimal :unit_sale_price

      t.timestamps
    end
  end
end
