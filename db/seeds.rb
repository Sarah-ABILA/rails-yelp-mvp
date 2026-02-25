# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Nettoyage de la base de données..."
Restaurant.destroy_all

puts "Création de 5 restaurants..."

  bristol = { name: "Epicure", address: "75008 Paris", phone_number: "01 53 43 43 40", category: "french" }
  east_mamma = { name: "East Mamma", address: "133 Rue du Faubourg Saint-Antoine, Paris", phone_number: "01 43 41 32 12", category: "italian" }
  kodawari = { name: "Kodawari Tsukiji", address: "12 Rue de Richelieu, Paris", phone_number: "09 70 91 12 41", category: "japanese" }
  le_pre_catelan = { name: "Le Pré Catelan", address: "Bois de Boulogne, 75016 Paris", phone_number: "01 44 14 41 14", category: "french" }
  faucon_belge = { name: "Le Faucon Belge", address: "Bruxelles", phone_number: "02 512 34 56", category: "belgian" }

  [bristol, east_mamma, kodawari, le_pre_catelan, faucon_belge].each do |attributes|
  restaurant = Restaurant.create!(attributes)
  puts "Créé : #{restaurant.name}"
end

puts "Terminé ! 5 restaurants ont été ajoutés."
