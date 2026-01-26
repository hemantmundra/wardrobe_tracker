class CreateClothingItemTags < ActiveRecord::Migration[8.0]
  def change
    create_table :clothing_item_tags do |t|
      t.references :clothing_item, null: false, foreign_key: true
      t.references :tag, null: false, foreign_key: true

      t.timestamps
    end

    add_index :clothing_item_tags, [:clothing_item_id, :tag_id], unique: true
  end
end
