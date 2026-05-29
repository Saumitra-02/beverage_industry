class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :name
      t.string :sku
      t.integer :price_cents
      t.decimal :alcohol_by_volume
      t.integer :stock_quantity

      t.timestamps
    end
  end
end
