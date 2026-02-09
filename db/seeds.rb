puts "Seeding database..."

# Load seed data files
require_relative "seeds/scent_notes_data"

# Seed Scent Notes
puts "Seeding scent notes..."
SCENT_NOTES_DATA.each do |attrs|
  ScentNote.find_or_create_by!(name: attrs[:name]) do |note|
    note.scent_family = attrs[:scent_family]
    note.note_type = attrs[:note_type]
    note.cas_number = attrs[:cas_number]
    note.description = attrs[:description]
    note.volatility = attrs[:volatility]
    note.longevity = attrs[:longevity]
    note.intensity = attrs[:intensity]
    note.olfactive_profile = attrs[:olfactive_profile]
    note.characteristics = attrs[:characteristics]
    note.synonyms = attrs[:synonyms]
    note.origin = attrs[:origin]
    note.extraction_method = attrs[:extraction_method]
    note.blending_tip = attrs[:blending_tip]
    note.abc_profile = attrs[:abc_profile]
  end
end
puts "  Created #{ScentNote.count} scent notes"

# Update existing notes with expanded data (for re-seeding)
puts "Updating scent notes with expanded data..."
SCENT_NOTES_DATA.each do |attrs|
  note = ScentNote.find_by(name: attrs[:name])
  next unless note
  note.update!(
    volatility: attrs[:volatility],
    longevity: attrs[:longevity],
    intensity: attrs[:intensity],
    olfactive_profile: attrs[:olfactive_profile],
    characteristics: attrs[:characteristics],
    synonyms: attrs[:synonyms],
    origin: attrs[:origin],
    extraction_method: attrs[:extraction_method],
    blending_tip: attrs[:blending_tip],
    abc_profile: attrs[:abc_profile]
  )
end
puts "  Updated scent notes with olfactive details"

# Seed Scent Note Pairings
if defined?(SCENT_NOTE_PAIRINGS_DATA)
  puts "Seeding scent note pairings..."
  SCENT_NOTE_PAIRINGS_DATA.each do |pairing|
    note1 = ScentNote.find_by(name: pairing[:note1])
    note2 = ScentNote.find_by(name: pairing[:note2])
    next unless note1 && note2

    ScentNotePairing.find_or_create_by!(scent_note: note1, paired_note: note2) do |p|
      p.harmony_type = pairing[:harmony_type]
      p.notes = pairing[:notes]
    end
  end
  puts "  Created #{ScentNotePairing.count} pairings"
end

# Load IFRA data if available
ifra_file = Rails.root.join("db/seeds/ifra_data.rb")
if File.exist?(ifra_file)
  require_relative "seeds/ifra_data"

  puts "Seeding IFRA ingredients..."
  IFRA_DATA.each do |data|
    ifra_ing = IfraIngredient.find_or_create_by!(name: data[:name]) do |ing|
      ing.cas_number = data[:cas_number]
      ing.amendment = data[:amendment]
      ing.notes = data[:notes]
    end

    data[:limits].each do |category, limit_data|
      IfraLimit.find_or_create_by!(ifra_ingredient: ifra_ing, category: category) do |limit|
        limit.restriction_type = limit_data[:type]
        limit.max_percentage = limit_data[:max]
        limit.notes = limit_data[:notes]
      end
    end
  end
  puts "  Created #{IfraIngredient.count} IFRA ingredients with #{IfraLimit.count} limits"
end

puts "Seeding complete!"
