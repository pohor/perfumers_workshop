puts "Seeding database..."

# Load seed data files
require_relative "seeds/scent_notes_data"
require_relative "seeds/scent_notes_expanded"
require_relative "seeds/scent_notes_batch2"
require_relative "seeds/scent_notes_batch3"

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
    note.extraction_method = attrs[:extraction_method]
    note.blending_tip = attrs[:blending_tip]
    note.abc_profile = attrs[:abc_profile]
  end
end
puts "  Created #{ScentNote.count} scent notes (original)"

# Seed Expanded Scent Notes
puts "Seeding expanded scent notes..."
SCENT_NOTES_EXPANDED.each do |attrs|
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
    note.extraction_method = attrs[:extraction_method]
    note.blending_tip = attrs[:blending_tip]
    note.abc_profile = attrs[:abc_profile]
  end
end
puts "  Created #{ScentNote.count} scent notes (with expanded)"

# Seed Batch 2 Scent Notes
puts "Seeding batch 2 scent notes..."
SCENT_NOTES_BATCH2.each do |attrs|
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
    note.extraction_method = attrs[:extraction_method]
    note.blending_tip = attrs[:blending_tip]
    note.abc_profile = attrs[:abc_profile]
  end
end
puts "  Created #{ScentNote.count} scent notes (with batch 2)"

# Seed Batch 3 Scent Notes (Firmenich, Symrise, Fraterworks)
puts "Seeding batch 3 scent notes..."
SCENT_NOTES_BATCH3.each do |attrs|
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
    note.extraction_method = attrs[:extraction_method]
    note.blending_tip = attrs[:blending_tip]
    note.abc_profile = attrs[:abc_profile]
  end
end
puts "  Created #{ScentNote.count} scent notes (with batch 3)"

# Seed Batch 4 Scent Notes (Rare Naturals, Modern Synthetics)
require_relative "seeds/scent_notes_batch4"
puts "Seeding batch 4 scent notes..."
SCENT_NOTES_BATCH4.each do |attrs|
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
    note.extraction_method = attrs[:extraction_method]
    note.blending_tip = attrs[:blending_tip]
    note.abc_profile = attrs[:abc_profile]
  end
end
puts "  Created #{ScentNote.count} scent notes (with batch 4)"

# Seed Batch 5 Scent Notes (Major Expansion)
require_relative "seeds/scent_notes_batch5"
puts "Seeding batch 5 scent notes..."
SCENT_NOTES_BATCH5.each do |attrs|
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
    note.extraction_method = attrs[:extraction_method]
    note.blending_tip = attrs[:blending_tip]
    note.abc_profile = attrs[:abc_profile]
  end
end
puts "  Created #{ScentNote.count} scent notes (with batch 5)"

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

# Update scent notes with blotter_hours and IFRA linkage
require_relative "seeds/scent_notes_metadata"
puts "Updating scent notes with blotter hours & IFRA links..."
ifra_lookup = IfraIngredient.all.index_by(&:name)
updated = 0
SCENT_NOTES_METADATA.each do |name, meta|
  note = ScentNote.find_by(name: name)
  next unless note
  attrs = { blotter_hours: meta[:blotter_hours] }
  if meta[:ifra_name] && ifra_lookup[meta[:ifra_name]]
    attrs[:ifra_ingredient_id] = ifra_lookup[meta[:ifra_name]].id
  end
  note.update!(attrs)
  updated += 1
end
puts "  Updated #{updated} scent notes with metadata"

# Update scent notes with split source properties
require_relative "seeds/scent_notes_source_data"
puts "Updating scent notes with source properties..."
source_updated = 0
SCENT_NOTES_SOURCE_DATA.each do |name, data|
  note = ScentNote.find_by(name: name)
  next unless note
  note.update!(
    botanical_source: data[:botanical_source],
    geographic_origin: data[:geographic_origin],
    producer: data[:producer]
  )
  source_updated += 1
end
puts "  Updated #{source_updated} scent notes with source data"

puts "Seeding complete!"
