class CategoriesController < ApplicationController
  def index
    @categories = Category.left_joins(:clothing_items)
                          .select("categories.*, COUNT(clothing_items.id) AS items_count")
                          .group("categories.id")
                          .order(:name)
  end

  def show
    @category = Category.find_by!(slug: params[:slug])
    @clothing_items = @category.clothing_items
                               .includes(:tags, image_attachment: :blob)

    # Search
    @clothing_items = @clothing_items.search(params[:q]) if params[:q].present?

    # Filter by color
    @clothing_items = @clothing_items.by_color(params[:color]) if params[:color].present?

    # Filter by tag
    @clothing_items = @clothing_items.by_tag(params[:tag]) if params[:tag].present?

    # Sort by purchase date
    sort_direction = params[:sort] == "oldest" ? :asc : :desc
    @clothing_items = @clothing_items.sorted_by_purchase_date(sort_direction)

    # For filter dropdowns
    @colors = @category.clothing_items.distinct_colors
    @tags = Tag.joins(:clothing_items)
               .where(clothing_items: { category_id: @category.id })
               .distinct
               .order(:name)
  end
end
