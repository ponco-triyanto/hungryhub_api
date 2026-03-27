# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Seeding data..."

r1 = Restaurant.create!(
  name: "Sushi Place",
  address: "Tokyo Street",
  opening_hours: "10:00-22:00"
)

r2 = Restaurant.create!(
  name: "Burger House",
  address: "NY Street",
  opening_hours: "09:00-21:00"
)

categories = ["main", "drink", "dessert"]

5.times do |i|
  MenuItem.create!(
    name: "Sushi #{i}",
    price: 10 + i,
    category: categories.sample,
    restaurant: r1
  )

  MenuItem.create!(
    name: "Burger #{i}",
    price: 8 + i,
    category: categories.sample,
    restaurant: r2
  )
end

puts "Done!"