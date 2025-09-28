class CreateOrders < ActiveRecord::Migration[7.2]
  def change
    create_table :orders do |t|
      t.integer :status, default: 0
      t.integer :total_cents, default: 0
      t.references :user, foreign_key: true
      t.timestamps
    end
  end
end
