class ClothingItemsController < ApplicationController
  before_action :set_clothing_item, only: [:show, :edit, :update, :destroy]

  def index
    @clothing_items = ClothingItem.includes(:category, :tags, image_attachment: :blob)

    # Search
    @clothing_items = @clothing_items.search(params[:q]) if params[:q].present?

    # Filter by color
    @clothing_items = @clothing_items.by_color(params[:color]) if params[:color].present?

    # Filter by tag
    @clothing_items = @clothing_items.by_tag(params[:tag]) if params[:tag].present?

    # Filter by category
    if params[:category_id].present?
      @clothing_items = @clothing_items.where(category_id: params[:category_id])
    end

    # Sort by purchase date (default: newest first)
    sort_direction = params[:sort] == "oldest" ? :asc : :desc
    @clothing_items = @clothing_items.sorted_by_purchase_date(sort_direction)

    # For filter dropdowns
    @colors = ClothingItem.distinct_colors
    @tags = Tag.order(:name)
    @categories = Category.order(:name)
  end

  def show
  end

  def new
    @clothing_item = ClothingItem.new
    load_form_data
  end

  def create
    @clothing_item = ClothingItem.new(clothing_item_params)

    if @clothing_item.save
      redirect_to @clothing_item, notice: "Item added to your wardrobe."
    else
      load_form_data
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    load_form_data
  end

  def update
    if @clothing_item.update(clothing_item_params)
      redirect_to @clothing_item, notice: "Item updated successfully."
    else
      load_form_data
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @clothing_item.destroy
    redirect_to clothing_items_path, notice: "Item removed from your wardrobe."
  end

  private

  def set_clothing_item
    @clothing_item = ClothingItem.find(params[:id])
  end

  def load_form_data
    @categories = Category.order(:name)
    @tags = Tag.order(:name)
  end

  def clothing_item_params
    params.require(:clothing_item).permit(
      :name,
      :description,
      :color,
      :brand,
      :size,
      :purchase_date,
      :purchase_price,
      :category_id,
      :image,
      tag_ids: []
    )
  end
end
