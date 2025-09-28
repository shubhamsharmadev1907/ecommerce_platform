class CreateProducts < ActiveRecord::Migration[7.2]
  def change
    create_table :products do |t|
      t.string :title, null: false
      t.text :description
      t.decimal :price, precision: 10, scale: 2, null: false, default: 0.0
      t.integer :inventory, default: 0
      t.references :category, foreign_key: true
      t.timestamps
    end
  end
end
