# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Seed the RottenPotatoes DB with some movies.
more_movies = [
    {:title => 'Freakier Friday', :rating => 'PG', :release_date => '08-Aug-2025'},
    {:title => 'Together', :rating => 'R', :release_date => '30-Jul-2025'},
    {:title => 'Blue Moon', :rating => 'M', :release_date => '17-Oct-2025'},
    {:title => 'Diablo', :rating => '15', :release_date => '13-Jun-2025'},
    {:title => 'The Plague', :rating => 'Not yet rated', :release_date => '24-Dec-2025'}
]

Movie.delete_all

more_movies.each do |movie|
  Movie.create!(movie)
end