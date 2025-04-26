# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
#seeding the database
Product.create([
    {name: "La Vie Est Belle", description: "An elegant perfume that makes you feel special.", price: 120.00, available: true},
    {name: "Pradox", description: "A frangrance for the confident women around the world.", price: 130.00, available: true},
    {name: "Black Opium", description: "Strong scent for special occasions.", price: 110.00, available: true},
    {name: "Libre", description: "Lo que no puedes olvidar.", price: 120.00, available: true},
    {name: "Libre Intense", description: "The perfect frangrance for you.", price: 130.00, available: true},
])

puts "The db was seeded successfully!"