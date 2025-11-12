class CreateHomes < ActiveRecord::Migration[8.1]
  def change
    create_table :homes do |t|
      t.string :address
      t.string :state
      t.integer :num_guests
      t.boolean :available
      t.references :owner, null: false, foreign_key: true
      t.datetime :date_posted

      t.timestamps
    end
  end
end
