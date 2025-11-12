  class AddPriceAndTypeToHomes < ActiveRecord::Migration[8.1]
    def change
      add_column :homes, :price_per_night, :decimal, precision: 8, scale: 2
      add_column :homes, :home_type, :integer, default: 0, null: false
    end
  end
