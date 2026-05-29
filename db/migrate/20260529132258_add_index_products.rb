class AddIndexProducts < ActiveRecord::Migration[8.0]
  def up
    add_column :products, :brand_id, :integer, if_not_exists: true
    add_index :products, :brand_id, name: "products_brand_id_idx", if_not_exists: true
  end

  def down
    remove_index :products, name: "products_brand_id_idx", if_exists: true
    remove_column :products, :brand_id, :integer, if_not_exists: true
  end
end
