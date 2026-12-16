# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
sfo = Airport.create!(code: "SFO")
nyc = Airport.create!(code: "NYC")
tex = Airport.create!(code: "TEX")
por = Airport.create!(code: "POR")
frc = Airport.create!(code: "FRC")
eng = Airport.create!(code: "ENG")

Flight.create!(
    departure: sfo,
    arrival: nyc,
    datetime: DateTime.new(2026, 12, 15, 13, 38, 0),
    duration: (3 * 60 * 60) # 3 hours
)
Flight.create!(
    departure: sfo,
    arrival: tex,
    datetime: DateTime.new(2026, 12, 17, 9, 0, 0),
    duration: (4 * 60 * 60)
)
Flight.create!(
    departure: por,
    arrival: nyc,
    datetime: DateTime.new(2026, 12, 19, 8, 0, 0),
    duration: (1 * 60 * 60)
)
Flight.create!(
    departure: frc,
    arrival: eng,
    datetime: DateTime.new(2026, 12, 19, 9, 0, 0),
    duration: (5 * 60 * 60)
)

Flight.create!(
    departure: frc,
    arrival: eng,
    datetime: DateTime.new(2026, 12, 19, 9, 0, 0),
    duration: (5 * 30 * 60)
)

Flight.create!(
    departure: frc,
    arrival: eng,
    datetime: DateTime.new(2026, 12, 19, 9, 0, 0),
    duration: (3 * 60 * 60) / 2
)
