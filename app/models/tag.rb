class Tag < ApplicationRecord
  has_many :clothing_item_tags, dependent: :destroy
  has_many :clothing_items, through: :clothing_item_tags

  validates :name, presence: true, uniqueness: { case_sensitive: false }

  before_save :downcase_name

  private

  def downcase_name
    self.name = name.downcase
  end
end
