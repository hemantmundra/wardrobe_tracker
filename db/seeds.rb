# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "Seeding database..."

# Categories
categories_data = [
  { name: "Tops", slug: "tops" },
  { name: "Bottoms", slug: "bottoms" },
  { name: "Dresses", slug: "dresses" },
  { name: "Outerwear", slug: "outerwear" },
  { name: "Shoes", slug: "shoes" },
  { name: "Accessories", slug: "accessories" },
  { name: "Activewear", slug: "activewear" },
  { name: "Formalwear", slug: "formalwear" }
]

categories = categories_data.map do |data|
  Category.find_or_create_by!(slug: data[:slug]) do |cat|
    cat.name = data[:name]
  end
end

puts "Created #{Category.count} categories"

# Tags
tags_data = %w[casual formal work weekend summer winter spring fall vintage designer sustainable everyday favorite]

tags = tags_data.map do |name|
  Tag.find_or_create_by!(name: name)
end

puts "Created #{Tag.count} tags"

# Sample clothing items
clothing_items_data = [
  {
    name: "Navy Oxford Shirt",
    category: "Tops",
    color: "navy",
    brand: "Uniqlo",
    size: "M",
    purchase_date: Date.new(2025, 3, 15),
    purchase_price: 39.90,
    description: "Classic button-down shirt, great for both casual and business casual.",
    tags: ["work", "casual", "favorite"]
  },
  {
    name: "White T-Shirt",
    category: "Tops",
    color: "white",
    brand: "Everlane",
    size: "M",
    purchase_date: Date.new(2025, 6, 1),
    purchase_price: 20.00,
    description: "Essential wardrobe staple. 100% organic cotton.",
    tags: ["casual", "everyday", "sustainable"]
  },
  {
    name: "Dark Wash Jeans",
    category: "Bottoms",
    color: "indigo",
    brand: "Levi's",
    size: "32x32",
    purchase_date: Date.new(2024, 11, 20),
    purchase_price: 89.50,
    description: "Slim fit 511. Goes with everything.",
    tags: ["casual", "everyday", "favorite"]
  },
  {
    name: "Khaki Chinos",
    category: "Bottoms",
    color: "tan",
    brand: "J.Crew",
    size: "32",
    purchase_date: Date.new(2025, 1, 10),
    purchase_price: 79.50,
    description: "Slim fit stretch chinos.",
    tags: ["work", "casual"]
  },
  {
    name: "Black Blazer",
    category: "Outerwear",
    color: "black",
    brand: "Suitsupply",
    size: "40R",
    purchase_date: Date.new(2024, 9, 5),
    purchase_price: 399.00,
    description: "Wool blend, half-canvassed. Perfect for interviews and events.",
    tags: ["formal", "work"]
  },
  {
    name: "Denim Jacket",
    category: "Outerwear",
    color: "blue",
    brand: "Levi's",
    size: "M",
    purchase_date: Date.new(2023, 4, 22),
    purchase_price: 98.00,
    description: "Classic trucker jacket. Gets better with age.",
    tags: ["casual", "weekend", "vintage"]
  },
  {
    name: "White Sneakers",
    category: "Shoes",
    color: "white",
    brand: "Common Projects",
    size: "42",
    purchase_date: Date.new(2025, 2, 14),
    purchase_price: 425.00,
    description: "Achilles Low. Investment piece.",
    tags: ["casual", "designer", "favorite"]
  },
  {
    name: "Brown Leather Boots",
    category: "Shoes",
    color: "brown",
    brand: "Red Wing",
    size: "10D",
    purchase_date: Date.new(2022, 10, 1),
    purchase_price: 329.00,
    description: "Iron Rangers. Break-in was worth it.",
    tags: ["casual", "fall", "winter"]
  },
  {
    name: "Gray Hoodie",
    category: "Tops",
    color: "gray",
    brand: "Reigning Champ",
    size: "M",
    purchase_date: Date.new(2025, 5, 8),
    purchase_price: 150.00,
    description: "Heavyweight French terry. Cozy and well-made.",
    tags: ["casual", "weekend", "favorite"]
  },
  {
    name: "Running Shorts",
    category: "Activewear",
    color: "black",
    brand: "Nike",
    size: "M",
    purchase_date: Date.new(2025, 7, 1),
    purchase_price: 45.00,
    description: "Dri-FIT with liner. Great for hot weather runs.",
    tags: ["summer"]
  },
  {
    name: "Leather Belt",
    category: "Accessories",
    color: "brown",
    brand: "Allen Edmonds",
    size: "34",
    purchase_date: Date.new(2024, 6, 15),
    purchase_price: 95.00,
    description: "Full grain leather, matches the boots.",
    tags: ["work", "formal", "everyday"]
  },
  {
    name: "Wool Scarf",
    category: "Accessories",
    color: "charcoal",
    brand: "Acne Studios",
    size: "One Size",
    purchase_date: Date.new(2023, 12, 1),
    purchase_price: 200.00,
    description: "Oversized wool scarf. Statement piece for winter.",
    tags: ["winter", "designer"]
  }
]

clothing_items_data.each do |item_data|
  category = Category.find_by!(name: item_data[:category])
  item_tags = item_data[:tags].map { |name| Tag.find_by!(name: name) }

  item = ClothingItem.find_or_initialize_by(name: item_data[:name])
  item.assign_attributes(
    category: category,
    color: item_data[:color],
    brand: item_data[:brand],
    size: item_data[:size],
    purchase_date: item_data[:purchase_date],
    purchase_price: item_data[:purchase_price],
    description: item_data[:description]
  )
  item.tags = item_tags
  item.save!
end

puts "Created #{ClothingItem.count} clothing items"
puts "Seeding complete!"
