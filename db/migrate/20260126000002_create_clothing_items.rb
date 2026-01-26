class CreateClothingItems < ActiveRecord::Migration[8.0]
  def change
    create_table :clothing_items do |t|
      t.string :name, null: false
      t.text :description
      t.string :color
      t.string :brand
      t.string :size
      t.date :purchase_date
      t.decimal :purchase_price, precision: 10, scale: 2
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end

    add_index :clothing_items, :color
    add_index :clothing_items, :purchase_date
  end
end
