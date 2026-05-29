class AddSkuIndexProducts < ActiveRecord::Migration[8.0]
  def up
    add_index :products, :sku, name: "products_sku_idx", if_not_exists: true
  end

  def down
    remove_index :products, name: "products_sku_idx", if_exists: true
  end
end
