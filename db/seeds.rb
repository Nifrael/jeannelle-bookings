# Données fictives pour travailler en local.
# Le script peut être relancé : il n'efface rien et ne crée pas de doublon.
#
# Utilisation : SEED_PASSWORD="un-mot-de-passe" bin/rails db:seed

# Ces comptes sont faux : ils ne doivent jamais exister sur le vrai site.
# On s'arrête sans erreur, car `db:prepare` lance ce fichier à la première mise en ligne.
if Rails.env.production?
  puts "Production : aucune donnée fictive créée."
  return
end

password = ENV["SEED_PASSWORD"]
abort "Il manque la variable SEED_PASSWORD." if password.blank?

# --- Comptes ---

alice = Therapist.find_or_create_by!(email: "admin@example.com") do |therapist|
  therapist.first_name = "Alice"
  therapist.last_name = "Exemple"
  therapist.role = "admin"
  therapist.password = password
end

camille = Therapist.find_or_create_by!(email: "therapeute@example.com") do |therapist|
  therapist.first_name = "Camille"
  therapist.last_name = "Exemple"
  therapist.role = "therapist"
  therapist.password = password
end

# --- Spécialités ---
# Le nombre de places est provisoire : à confirmer avec le centre (SPEC.md, section 11).

yin_yoga = Speciality.find_or_create_by!(name: "Yin yoga") do |speciality|
  speciality.default_max_attendance = 8
end

stretch_yoga = Speciality.find_or_create_by!(name: "Stretch yoga") do |speciality|
  speciality.default_max_attendance = 8
end

core_yoga = Speciality.find_or_create_by!(name: "Core yoga") do |speciality|
  speciality.default_max_attendance = 8
end

# --- Créneaux ---

tomorrow = Time.current.tomorrow

Availability.find_or_create_by!(therapist: alice, starts_at: tomorrow.change(hour: 10)) do |availability|
  availability.ends_at = tomorrow.change(hour: 11)
  availability.speciality = yin_yoga
  availability.max_attendance = yin_yoga.default_max_attendance
end

Availability.find_or_create_by!(therapist: camille, starts_at: tomorrow.change(hour: 14)) do |availability|
  availability.ends_at = tomorrow.change(hour: 15)
  availability.speciality = stretch_yoga
  availability.max_attendance = stretch_yoga.default_max_attendance
end

Availability.find_or_create_by!(therapist: camille, starts_at: tomorrow.change(hour: 16)) do |availability|
  availability.ends_at = tomorrow.change(hour: 17)
  availability.speciality = core_yoga
  availability.max_attendance = core_yoga.default_max_attendance
end

puts "Dans la base : #{Therapist.count} comptes, #{Speciality.count} spécialités, #{Availability.count} créneaux."
