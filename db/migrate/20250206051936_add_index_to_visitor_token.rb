class AddIndexToVisitorToken < ActiveRecord::Migration[8.0]
  def change
    add_index :visitors, :token
  end
end
