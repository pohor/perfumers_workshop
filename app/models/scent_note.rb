class ScentNote < ApplicationRecord
  include Sluggable
  alias_attribute :manufacturer, :producer
  alias_attribute :origin, :geographic_origin
  alias_attribute :manufacturer, :producer
  alias_attribute :origin, :geographic_origin
  enum :scent_family, {
    floral: 0, oriental: 1, woody: 2, fresh: 3,
    citrus: 4, fougere: 5, chypre: 6, gourmand: 7,
    aquatic: 8, green: 9, spicy: 10, musk: 11, amber: 12
  }

  enum :note_type, { top: 0, middle: 1, base: 2 }
  enum :volatility, { low_volatility: 0, medium_volatility: 1, high_volatility: 2 }, prefix: true
  enum :longevity, { short_longevity: 0, medium_longevity: 1, long_longevity: 2, very_long_longevity: 3 }, prefix: true
  enum :intensity, { soft: 0, moderate: 1, strong: 2, powerful: 3 }

  belongs_to :ifra_ingredient, optional: true

  has_many :ingredient_scent_notes, dependent: :destroy
  has_many :ingredients, through: :ingredient_scent_notes
  has_many :scent_note_pairings, dependent: :destroy
  has_many :paired_notes, through: :scent_note_pairings, source: :paired_note
  has_many :reverse_pairings, class_name: "ScentNotePairing", foreign_key: :paired_note_id, dependent: :destroy

  validates :name, presence: true, uniqueness: true
  validates :scent_family, presence: true
  validates :note_type, presence: true

  # Compatible families based on the Fragrance Wheel and Perfumers World ABC System
  # Floral (F) pairs with: Oriental, Fresh, Citrus
  # Oriental (O) pairs with: Floral, Woody, Gourmand
  # Woody (W) pairs with: Oriental, Fresh, Chypre, Green
  # Fresh (F) pairs with: Citrus, Aquatic, Green, Floral
  # Citrus (C) pairs with: Fresh, Floral, Woody, Spicy
  # Fougere (F) is a complex accord, pairs with: Lavender (Floral), Oakmoss (Chypre), Coumarin (Gourmand)
  # Chypre (C) pairs with: Fruity, Floral, Woody
  # Gourmand (G) pairs with: Oriental, Fruity, Spicy
  # Aquatic (A) pairs with: Fresh, Floral, Citrus
  # Green (G) pairs with: Floral, Fresh, Woody
  # Spicy (S) pairs with: Oriental, Woody, Gourmand, Citrus
  # Musk (M) pairs with: Floral, Woody, Oriental (universal fixative)
  # Amber (A) pairs with: Oriental, Woody, Gourmand
  # Strict Compatibility Rules based on Fragrance Wheel & User Request

  # 1. Complementary (Adjacent/Neighbors)
  ADJACENT_FAMILIES = {
    floral:   [ :soft_floral, :oriental, :citrus, :fruity, :green ], # Expanded for "Next Door" logic
    oriental: [ :floral, :woody, :gourmand, :amber, :spicy ],
    woody:    [ :oriental, :chypre, :fresh, :aromatic ],
    fresh:    [ :citrus, :green, :aquatic, :aromatic ],
    citrus:   [ :fresh, :fruity, :green ],
    fougere:  [ :citrus, :woody, :spicy, :chypre, :herbal ], # "Fern" logic (Aromatic/Woody)
    chypre:   [ :woody, :floral, :fruity ],
    gourmand: [ :oriental, :fruity, :spicy ],
    aquatic:  [ :fresh, :citrus, :green ],
    green:    [ :fresh, :floral, :citrus ],
    spicy:    [ :oriental, :woody, :gourmand ],
    musk:     [ :floral, :woody, :oriental ],
    amber:    [ :oriental, :woody, :spicy ]
  }.freeze

  # 2. Contrasting (Opposites Attract)
  OPPOSITE_FAMILIES = {
    floral:   [ :woody, :spicy, :leather, :musk ],
    oriental: [ :fresh, :citrus, :aquatic, :green ],
    woody:    [ :floral, :fruity, :gourmand, :fresh ],
    fresh:    [ :oriental, :spicy, :amber, :gourmand ],
    citrus:   [ :woody, :oriental, :amber, :spicy ],
    fougere:  [ :floral, :gourmand, :fruity ], # Contrast
    chypre:   [ :gourmand, :aquatic, :oriental ],
    gourmand: [ :fresh, :citrus, :aquatic, :green, :chypre ],
    aquatic:  [ :oriental, :spicy, :woody, :gourmand ],
    green:    [ :oriental, :spicy, :gourmand, :amber ],
    spicy:    [ :fresh, :aquatic, :green, :citrus, :floral ],
    musk:     [ :fresh, :citrus, :green, :aquatic ],
    amber:    [ :fresh, :citrus, :green, :aquatic ]
  }.freeze

  # 3. Well-Tested Specific Pairings (User Provided)
  WELL_TESTED_PAIRINGS = {
    "Vanilla" => { families: [ :floral ] }, # Vanilla + Floral
    "Rose" => { names: [ "Oud", "Agarwood" ] }, # Oud + Rose
    "Oud" => { names: [ "Rose" ] },
    "Agarwood" => { names: [ "Rose" ] },
    "Sandalwood" => { families: [ :citrus, :coconut ] }, # Citrus + Woody, Coconut + Sandalwood
    "Coconut" => { names: [ "Sandalwood", "Eucalyptus", "Oak" ] },
    "Lavender" => { names: [ "Mint", "Amber", "Incense" ] },
    "Bergamot" => { names: [ "White Moss", "Patchouli" ] },
    "Mandarin" => { names: [ "Vetiver" ] },
    "Vetiver" => { names: [ "Fig", "Mandarin" ] },
    "Fig" => { names: [ "Vetiver" ] },
    "Jasmine" => { names: [ "Black Pepper" ] },
    "Geranium" => { names: [ "Cedar", "Patchouli" ] },
    "Sea Salt" => { names: [ "Cedar" ] },
    "Musk" => { families: [ :gourmand, :fruity ] }, # Musk + Gourmand, Fruity + Musky
    "Green" => { families: [ :citrus ], names: [ "Smoke" ] } # Green + Citrus, Green + Smoky (Approximated w/ Smoke)
  }.freeze

  # Helper to get families for a rule type
  def self.get_families(rule_set, family)
    rule_set[family.to_sym] || []
  end

  def characteristics_list
    characteristics&.split(",")&.map(&:strip) || []
  end

  def all_paired_notes
    forward_ids = scent_note_pairings.pluck(:paired_note_id)
    reverse_ids = ScentNotePairing.where(paired_note_id: id).pluck(:scent_note_id)
    ScentNote.where(id: (forward_ids + reverse_ids).uniq)
  end

  def all_pairings_with_details
    forward = scent_note_pairings.includes(:paired_note).map do |p|
      { note: p.paired_note, harmony_type: p.harmony_type, notes: p.notes }
    end
    reverse = ScentNotePairing.where(paired_note_id: id).includes(:scent_note).map do |p|
      { note: p.scent_note, harmony_type: p.harmony_type, notes: p.notes }
    end
    forward + reverse
  end

  # Returns a list of suggested pairings based on:
  # 1. Family compatibility
  # 1. ABC Profile dominance: Prefer notes that share a dominant facet (Accordion method)
  # 2. Family compatibility: Must be compatible
  # 3. Note type balance: Suggest different volatility
  # Returns suggested pairings based on Strict User Rules
  def suggested_pairings(limit: 300)
    suggestions = []

    # 1. Well-Tested Specific Pairings (Highest Priority)
    # Check if this specific note has hardcoded rules
    if WELL_TESTED_PAIRINGS[name]
      rule = WELL_TESTED_PAIRINGS[name]

      # Name-based matches
      if rule[:names]
        suggestions.concat(ScentNote.where(name: rule[:names]))
      end

      # Family-based matches for this specific note
      if rule[:families]
        suggestions.concat(ScentNote.where(scent_family: rule[:families]))
      end
    end

    # 1.1 Generic Family Rules from User Request (Applies to all notes of a family)
    case scent_family.to_sym
    when :green
      suggestions.concat(ScentNote.where(scent_family: [ :citrus ])) # Green + Citrus
      # TODO: Handle Smoky if it exists as a family or note
    when :fruity
      suggestions.concat(ScentNote.where(scent_family: [ :musk ])) # Fruity + Musky
    when :musk
      suggestions.concat(ScentNote.where(scent_family: [ :fruity, :gourmand ])) # Musky + Fruity/Gourmand
    when :fougere # "Fern"
      # User said: "All ingredients, not the one matching the families of the fern scent"
      # Fix: Fern should pair with Aromatic, Woody, Citrus
      suggestions.concat(ScentNote.where(scent_family: [ :woody, :citrus, :spicy ]))
    when :gourmand
      suggestions.concat(ScentNote.where(scent_family: [ :fruity ])) # Gourmand + Fruity
    when :citrus
      suggestions.concat(ScentNote.where(scent_family: [ :woody ])) # Citrus + Woody
    when :woody
      suggestions.concat(ScentNote.where(scent_family: [ :citrus ])) # Woody + Citrus
    when :floral
      suggestions.concat(ScentNote.where(name: "Vanilla")) # Floral + Vanilla
      suggestions.concat(ScentNote.where(scent_family: [ :leather ])) # Floral + Leather
    when :leather
      suggestions.concat(ScentNote.where(scent_family: [ :floral ])) # Leather + Floral
    end

    # 2. Complementary Families (Adjacent)
    # Pair scents that share similar profiles
    adjacent = ADJACENT_FAMILIES[scent_family.to_sym] || []
    suggestions.concat(ScentNote.where(scent_family: adjacent))

    # 3. Contrasting Families (Opposites)
    # Combine opposites for dynamic effect
    opposite = OPPOSITE_FAMILIES[scent_family.to_sym] || []
    suggestions.concat(ScentNote.where(scent_family: opposite))

    # FILTERING
    # Remove self
    suggestions.uniq!
    suggestions.reject! { |n| n.id == id }

    # Remove existing pairings
    already_paired_ids = all_paired_notes.pluck(:id)
    suggestions.reject! { |n| already_paired_ids.include?(n.id) }

    # SCORING/SORTING

    scored = suggestions.map do |candidate|
      score = 0

      # Is it a specific well-tested name match?
      if WELL_TESTED_PAIRINGS[name] && WELL_TESTED_PAIRINGS[name][:names]&.include?(candidate.name)
        score += 10
      end

      # Is it a specific well-tested family match?
      if WELL_TESTED_PAIRINGS[name] && WELL_TESTED_PAIRINGS[name][:families]&.include?(candidate.scent_family.to_sym)
        score += 8
      end

      # Is it generic well-tested family match? (e.g. Citrus <-> Woody)
      score += 6 if is_generic_well_tested?(candidate)

      # Is it Complementary?
      score += 5 if ADJACENT_FAMILIES[scent_family.to_sym]&.include?(candidate.scent_family.to_sym)

      # Is it Contrasting?
      score += 5 if OPPOSITE_FAMILIES[scent_family.to_sym]&.include?(candidate.scent_family.to_sym)

      # Note Type Balance (Bonus +2)
      if note_type != candidate.note_type
        score += 2
      end

      [ candidate, score ]
    end

    # Return sorted by score
    scored.sort_by { |_, score| -score }.map(&:first).take(limit)
  end

  def is_generic_well_tested?(candidate)
    case scent_family.to_sym
    when :citrus then candidate.scent_family == "woody"
    when :woody then candidate.scent_family == "citrus"
    when :green then candidate.scent_family == "citrus"
    when :fruity then candidate.scent_family == "musk"
    when :musk then [ "fruity", "gourmand" ].include?(candidate.scent_family)
    when :gourmand then candidate.scent_family == "fruity"
    when :leather then candidate.scent_family == "floral"
    when :floral then candidate.scent_family == "leather"
    else false
    end
  end
end
