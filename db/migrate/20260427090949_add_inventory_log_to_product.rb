class AddInventoryLogToProduct < ActiveRecord::Migration[8.1]
  def change
    add_reference :products, :inventory_log,  foreign_key: true
  end
end
