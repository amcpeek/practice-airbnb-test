class FixHomeTypeConstraints < ActiveRecord::Migration[8.1]
  def change
    change_column_default :homes, :home_type, 0
    change_column_null :homes, :home_type, false, 0
  end
end
