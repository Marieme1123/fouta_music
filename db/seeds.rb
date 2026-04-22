# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# 1. Nettoyage de la base de données
puts "Nettoyage de la base de données..."
Album.destroy_all
Track.destroy_all

# 2. Les données de l'énoncé (Partie Albums)
puts "Préparation des données des albums..."
album_array = [
  {title:'For Those About To Rock We Salute You', artist:'AC/DC'},
  {title:'Balls to the Wall', artist:'Accept'},
  # ... ICI TU COLLES TOUT LE RESTE DE LA LISTE ALBUM_ARRAY DE TON ÉNONCÉ ...
  {title:'Koyaanisqatsi (Soundtrack from the Motion Picture)', artist:'Philip Glass Ensemble'}
]

# 3. Les données de l'énoncé (Partie Tracks)
puts "Préparation des données des musiques..."
tracks_array = [
  {title:'For Those About To Rock (We Salute You)',album:'For Those About To Rock We Salute You',artist:'AC/DC',duration:343719,size:11170334,price:0.99},
  # ... ICI TU COLLES TOUT LE RESTE DE LA LISTE TRACKS_ARRAY DE TON ÉNONCÉ ...
  {title:'A', album:'Big Ones', artist:'Aerosmith', duration:295680, size:9719579, price:0.99}
]

# 4. L'ENREGISTREMENT RÉEL DANS LA BDD (TRÈS IMPORTANT)
# L'énoncé te donne les listes, mais pas l'ordre de les créer. 
# On utilise create! pour qu'une erreur s'affiche si quelque chose bloque.

puts "Insertion des albums dans la base de données (cela peut prendre un instant)..."
Album.create!(album_array)

puts "Insertion des musiques (tracks) dans la base de données..."
Track.create!(tracks_array)

puts "✅ Succès ! La BDD Fouta Music est prête."
puts "Albums créés : #{Album.count}"
puts "Tracks créées : #{Track.count}"