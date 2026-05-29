class CreateOrderItems < ActiveRecord::Migration[8.0]
  def change
    create_table :order_items do |t|
      t.integer :quantity
      t.integer :unit_price_cents

      t.timestamps
    end
  end
end
