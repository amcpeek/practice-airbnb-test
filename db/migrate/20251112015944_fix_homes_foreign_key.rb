class FixHomesForeignKey < ActiveRecord::Migration[8.1]
    def change
      remove_foreign_key :homes, :owners
      add_foreign_key :homes, :users, column: :owner_id
    end
end
