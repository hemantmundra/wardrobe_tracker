class ClothingItemTag < ApplicationRecord
  belongs_to :clothing_item
  belongs_to :tag

  validates :clothing_item_id, uniqueness: { scope: :tag_id }
end
