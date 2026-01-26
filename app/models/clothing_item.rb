class ClothingItem < ApplicationRecord
  belongs_to :category
  has_many :clothing_item_tags, dependent: :destroy
  has_many :tags, through: :clothing_item_tags
  has_one_attached :image

  validates :name, presence: true
  validates :purchase_price, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  # Search by name or description
  scope :search, ->(query) {
    return all if query.blank?
    where("name ILIKE :q OR description ILIKE :q", q: "%#{sanitize_sql_like(query)}%")
  }

  # Filter by color
  scope :by_color, ->(color) {
    return all if color.blank?
    where(color: color)
  }

  # Filter by tag name
  scope :by_tag, ->(tag_name) {
    return all if tag_name.blank?
    joins(:tags).where(tags: { name: tag_name })
  }

  # Filter by category
  scope :by_category, ->(category) {
    return all if category.blank?
    where(category: category)
  }

  # Sort by purchase date
  scope :sorted_by_purchase_date, ->(direction = :desc) {
    dir = direction.to_s == "asc" ? :asc : :desc
    order(purchase_date: dir)
  }

  # Get distinct colors for filter dropdown
  def self.distinct_colors
    where.not(color: [nil, ""]).distinct.pluck(:color).sort
  end
end
