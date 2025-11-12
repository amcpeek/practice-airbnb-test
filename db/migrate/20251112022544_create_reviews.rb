class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.references :author, null: false, foreign_key: { to_table: :users }
      t.references :home, null: false, foreign_key: true
      t.string :title
      t.integer :stars
      t.text :description
      t.boolean :publish

      t.timestamps
    end
  end
end
