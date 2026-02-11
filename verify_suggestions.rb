# Verify Suggested Pairings Logic
puts "Verification Script for Suggested Pairings"
puts "========================================"

# Test with a few different notes
notes_to_test = ScentNote.where(name: [ "Rose", "Bergamot", "Sandalwood", "Vanilla" ]).limit(4)

if notes_to_test.empty?
  puts "No notes found to test. Picking random notes."
  notes_to_test = ScentNote.order("RAND()").limit(3)
end

notes_to_test.each do |note|
  puts "\nTesting Note: #{note.name} (#{note.scent_family}, #{note.note_type})"
  puts "ABC Profile: #{note.abc_profile}"

  suggestions = note.suggested_pairings(limit: 5)

  if suggestions.empty?
    puts "  No suggestions found."
  else
    suggestions.each do |suggestion|
      puts "  -> Suggested: #{suggestion.name} (#{suggestion.scent_family}, #{suggestion.note_type})"

      # Verify family compatibility
      adjacent = ScentNote::ADJACENT_FAMILIES[note.scent_family.to_sym]
      opposite = ScentNote::OPPOSITE_FAMILIES[note.scent_family.to_sym]
      is_compatible = (adjacent&.include?(suggestion.scent_family.to_sym) || opposite&.include?(suggestion.scent_family.to_sym))
      puts "     Compatible? #{is_compatible ? 'Yes' : 'No'} (Adj/Opp)"

      # Verify note type balance (just informational)
      puts "     Note Type: #{suggestion.note_type} (Current: #{note.note_type})"
    end
  end
end
