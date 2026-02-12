module ApplicationHelper
  include Pagy::Frontend

  def nav_link_class(path)
    request.path.start_with?(path) ? "nav-link active" : "nav-link"
  end

  # Consistent color for any characteristic string — hashes the name
  # to pick from a palette of soft, design-system-friendly tones.
  CHAR_TAG_COLORS = [
    { bg: "rgba(93, 140, 106, 0.14)",  text: "#3d6b48" },  # sage
    { bg: "rgba(107, 143, 163, 0.14)", text: "#3a6478" },  # slate blue
    { bg: "rgba(196, 162, 77, 0.14)",  text: "#7a6320" },  # gold
    { bg: "rgba(138, 107, 163, 0.14)", text: "#5e3f7a" },  # lavender
    { bg: "rgba(196, 93, 93, 0.12)",   text: "#8b3a3a" },  # rose
    { bg: "rgba(163, 126, 88, 0.14)",  text: "#6b4e2f" },  # caramel
    { bg: "rgba(88, 145, 140, 0.14)",  text: "#2f6b66" },  # teal
    { bg: "rgba(180, 120, 140, 0.14)", text: "#7a3e55" },  # mauve
    { bg: "rgba(140, 140, 88, 0.14)",  text: "#5c5c2b" },  # olive
    { bg: "rgba(120, 130, 170, 0.14)", text: "#3e4670" },  # periwinkle
    { bg: "rgba(170, 120, 90, 0.14)",  text: "#6b3f22" },  # copper
    { bg: "rgba(100, 160, 120, 0.14)", text: "#2d6b3f" }  # emerald
  ].freeze

  def char_tag_style(characteristic)
    color = CHAR_TAG_COLORS[characteristic.downcase.bytes.sum % CHAR_TAG_COLORS.length]
    "background:#{color[:bg]};color:#{color[:text]}"
  end

  # Clickable characteristic tag that adds to the characteristics[] filter
  def char_tag_link(characteristic)
    current_chars = Array(params[:characteristics])
    if current_chars.include?(characteristic)
      # Already active — link removes it
      new_chars = current_chars - [ characteristic ]
      new_params = request.query_parameters.except("characteristics")
      new_params["characteristics"] = new_chars if new_chars.any?
      link_to characteristic, scent_notes_path(new_params),
        class: "char-tag char-tag-active", style: char_tag_style(characteristic)
    else
      new_chars = current_chars + [ characteristic ]
      link_to characteristic, scent_notes_path(request.query_parameters.merge("characteristics" => new_chars)),
        class: "char-tag", style: char_tag_style(characteristic)
    end
  end

  # Build a scent_notes_path that merges a new filter with existing query params
  def scent_filter_path(new_params)
    scent_notes_path(request.query_parameters.merge(new_params))
  end

  # Helpers to check if a scent note filter is currently active
  def scent_filter_active?
    %i[scent_family note_type volatility longevity intensity].any? { |k| params[k].present? } ||
      Array(params[:characteristics]).any?
  end

  # Fragrance wheel ordering — adjacent families are olfactively related
  SCENT_CIRCLE_ORDER = %w[
    citrus fresh green aquatic floral oriental amber
    gourmand spicy woody chypre fougere musk
  ].freeze

  FAMILY_COLORS = {
    "citrus"   => { fill: "#F5D76E", text: "#6B5B1B" },
    "fresh"    => { fill: "#A8E6CF", text: "#2B6B4F" },
    "green"    => { fill: "#7BC67E", text: "#1F4D22" },
    "aquatic"  => { fill: "#87CEEB", text: "#1B4F72" },
    "floral"   => { fill: "#F4A7BB", text: "#7A2740" },
    "oriental" => { fill: "#D4A06A", text: "#5C3A1E" },
    "amber"    => { fill: "#E8B960", text: "#6B4E1B" },
    "gourmand" => { fill: "#C9956B", text: "#4A2E14" },
    "spicy"    => { fill: "#E07B54", text: "#5C2810" },
    "woody"    => { fill: "#A0785A", text: "#3E2712" },
    "chypre"   => { fill: "#8BA888", text: "#2E4A2B" },
    "fougere"  => { fill: "#6B9B8A", text: "#1E3E32" },
    "musk"     => { fill: "#C8A2C8", text: "#5A2D5A" }
  }.freeze

  # Subgroup taxonomy — maps each family to ordered subgroups,
  # each subgroup maps to its member note names.
  # Notes not listed fall into a catch-all subgroup.
  FAMILY_SUBGROUPS = {
    "citrus" => [
      { name: "Fresh Citrus",    notes: %w[Lemon Lime Grapefruit] },
      { name: "Sweet Citrus",    notes: [ "Orange", "Mandarin", "Blood Orange", "Kumquat", "Tangerine", "Clementine" ] },
      { name: "Aromatic Citrus", notes: [ "Bergamot", "Petitgrain", "Yuzu", "Bitter Orange", "Citron" ] },
      { name: "Herbal Citrus",   notes: [ "Lemongrass", "Verbena", "Litsea Cubeba", "Citral" ] }
    ],
    "fresh" => [
      { name: "Aromatic Herbs",  notes: [ "Rosemary", "Thyme", "Sage", "Oregano", "Marjoram", "Clary Sage" ] },
      { name: "Cool Fresh",      notes: [ "Eucalyptus", "Peppermint", "Spearmint", "Camphor", "Methyl Salicylate" ] },
      { name: "Anise Herbs",     notes: %w[Tarragon Dill] },
      { name: "Fresh Fruits",    notes: %w[Apple Pear Lychee Pomegranate Watermelon Melon] },
      { name: "Aroma Chemicals", notes: [ "Hedione", "Linalool", "Linalyl Acetate", "Dihydromyrcenol", "Aldehyde C-9", "Aldehyde C-10", "Aldehyde C-11", "Aldehyde C-12" ] },
      { name: "Tea",             notes: [ "Black Tea", "White Tea" ] },
      { name: "Sweet Herbal",    notes: [ "Blue Tansy" ] }
    ],
    "green" => [
      { name: "Leafy Green",     notes: [ "Violet Leaf", "Fig Leaf", "Galbanum", "Grass", "Bergamot Leaf", "Tomato Leaf" ] },
      { name: "Herbal Green",    notes: [ "Basil", "Bamboo", "Ivy", "Fern", "Cannabis", "Absinthe" ] },
      { name: "Fruity Green",    notes: [ "Green Tea", "Fig", "Blackcurrant", "Rhubarb" ] },
      { name: "Cool Green",      notes: %w[Cucumber Mate] },
      { name: "Root Green",      notes: [ "Angelica Root", "Carrot Seed", "Tagetes" ] }
    ],
    "aquatic" => [
      { name: "Marine",          notes: [ "Sea Salt", "Seaweed", "Sea Breeze", "Seashell" ] },
      { name: "Atmospheric",     notes: [ "Ozonic", "Rain", "Calone", "Floralozone" ] },
      { name: "Aquatic Floral",  notes: [ "Water Lily", "Lotus" ] },
      { name: "Coastal Wood",    notes: %w[Driftwood] }
    ],
    "floral" => [
      { name: "White Floral",    notes: [ "Jasmine", "Jasmine Sambac", "Tuberose", "Tuberose Absolute", "Gardenia", "Magnolia", "Ylang Ylang", "Frangipani", "Tiare", "Lily", "Indole" ] },
      { name: "Fresh Floral",    notes: [ "Neroli", "Lily of the Valley", "Geranium", "Lavender", "Freesia", "Peony", "Peony Bud", "Cherry Blossom", "Poppy", "Palmarosa" ] },
      { name: "Powdery Floral",  notes: [ "Rose", "Iris", "Violet", "Mimosa", "Heliotrope", "Wisteria", "Orris Root", "Alpha-Isomethyl Ionone", "Beta Ionone" ] },
      { name: "Green Floral",    notes: [ "Narcissus", "Hyacinth", "Cyclamen Aldehyde", "Paradisone", "Symrise SymTrap" ] },
      { name: "Spicy Floral",    notes: %w[Carnation Marigold Champaca] },
      { name: "Exotic Floral",   notes: [ "Orchid", "Hibiscus", "Boronia" ] },
      { name: "Garden Floral",   notes: [ "Honeysuckle", "Linden Blossom", "Chamomile", "Osmanthus", "Terpineol" ] },
      { name: "Rose Molecules",  notes: [ "Phenylethyl Alcohol", "Geraniol", "Citronellol", "Damascone Alpha", "Damascenone" ] },
      { name: "Floral Aroma Chemicals", notes: [ "Hydroxycitronellal", "Hedione HC" ] }
    ],
    "oriental" => [
      { name: "Sacred Resins",   notes: [ "Frankincense", "Myrrh", "Incense", "Copal", "Dragon's Blood" ] },
      { name: "Sweet Balsams",   notes: [ "Benzoin", "Opoponax", "Styrax", "Peru Balsam", "Tolu Balsam", "Benzyl Benzoate" ] },
      { name: "Sweet Oriental",  notes: [ "Vanilla", "Tonka Bean" ] },
      { name: "Fresh Resins",    notes: [ "Elemi", "Mastic" ] },
      { name: "Exotic Herbs",    notes: %w[Davana Immortelle] }
    ],
    "amber" => [
      { name: "Classic Amber",   notes: [ "Labdanum", "Amber", "Sylvamber", "Beeswax Absolute" ] },
      { name: "Marine Amber",    notes: [ "Ambergris", "Ambroxan", "Cetalox" ] }
    ],
    "gourmand" => [
      { name: "Confection",      notes: [ "Caramel", "Honey", "Cotton Candy", "Marshmallow", "Praline", "Dulce de Leche", "Maple" ] },
      { name: "Roasted",         notes: %w[Coffee Cocoa Tobacco] },
      { name: "Nuts & Dairy",    notes: %w[Coconut Almond Pistachio Hazelnut Milk Butter] },
      { name: "Berries",         notes: %w[Raspberry Strawberry Blackberry Cherry Blueberry Grape] },
      { name: "Stone Fruits",    notes: [ "Peach", "Apricot", "Plum", "Nectaryl" ] },
      { name: "Tropical Fruits", notes: [ "Mango", "Passion Fruit", "Pineapple", "Banana", "Massoia Bark" ] },
      { name: "Boozy",           notes: %w[Rum Whisky] },
      { name: "Baked",           notes: [ "Bread Crust", "Popcorn" ] },
      { name: "Vanilla Molecules", notes: [ "Vanillin", "Ethyl Vanillin", "Ethyl Maltol", "Heliotropin" ] },
      { name: "Lactones",        notes: [ "Gamma-Undecalactone", "Gamma-Decalactone", "Delta-Decalactone" ] }
    ],
    "spicy" => [
      { name: "Warm Spice",      notes: [ "Cinnamon", "Clove", "Nutmeg", "Cumin", "Turmeric", "Caraway", "Eugenol" ] },
      { name: "Fresh Spice",     notes: [ "Cardamom", "Ginger", "Black Pepper", "Pink Pepper", "Coriander", "Juniper", "Szechuan Pepper" ] },
      { name: "Anise Spice",     notes: [ "Star Anise", "Fennel", "Anise" ] },
      { name: "Exotic Spice",    notes: %w[Saffron Wasabi] }
    ],
    "woody" => [
      { name: "Sandalwood",          notes: [ "Sandalwood", "Santal Mysore", "Dreamwood", "Javanol", "Polysantol", "Dartanol", "Firsantol", "Ebanol", "Sandalore", "Bacdanol" ] },
      { name: "Cedar & Conifer",     notes: [ "Cedarwood", "Pine", "Cypress", "Hinoki", "Atlas Cedar", "Virginia Cedar", "Fir Balsam", "Spruce" ] },
      { name: "Dark Wood",           notes: [ "Oud", "Agarwood", "Patchouli", "Vetiver", "Ebony", "Nagarmotha", "Cade" ] },
      { name: "Tropical Wood",       notes: [ "Rosewood", "Teak", "Guaiac Wood", "Gaiac", "Mahogany", "Amyris", "Ho Wood" ] },
      { name: "Modern Wood",         notes: [ "Iso E Super", "Clearwood", "Cashmeran", "Birch", "Norlimbanol", "Georgywood", "Timbersilk", "Orbitone" ] },
      { name: "Smoky Wood",          notes: [ "Smoke", "Bamboo Wood", "Driftwood Accord" ] }
    ],
    "chypre" => [
      { name: "Mossy",           notes: %w[Oakmoss Treemoss Moss Cistus] },
      { name: "Leather",         notes: [ "Leather", "Suede", "Birch Tar" ] },
      { name: "Earthy",          notes: [ "Mushroom", "Truffle", "Soil", "Spikenard", "Costus Root" ] }
    ],
    "fougere" => [
      { name: "Aromatic",        notes: [ "Coumarin", "Hay", "Dihydrocoumarin", "Sclareol" ] }
    ],
    "musk" => [
      { name: "Clean Musk",      notes: [ "White Musk", "Skin Musk", "Egyptian Musk", "Galaxolide", "Linen", "Helvetolide", "Sylkolide" ] },
      { name: "Noble Musk",      notes: [ "Muscone", "Powder", "Ethylene Brassylate", "Exaltolide", "Habanolide", "Velvione", "Musk Ketone" ] },
      { name: "Animalic Musk",   notes: [ "Ambrette Seed", "Civet", "Castoreum", "Hyraceum" ] }
    ]
  }.freeze

  def scent_circle_data
    all_notes = ScentNote.select(:id, :name, :scent_family, :note_type, :volatility, :characteristics, :slug)
                         .group_by(&:scent_family)

    # Build pairing lookup: note_id → [{ id:, name:, harmonyType: }]
    pairings_map = Hash.new { |h, k| h[k] = [] }
    ScentNotePairing.includes(:scent_note, :paired_note).find_each do |p|
      pairings_map[p.scent_note_id] << { id: p.paired_note_id, name: p.paired_note.name, harmonyType: p.harmony_type }
      pairings_map[p.paired_note_id] << { id: p.scent_note_id, name: p.scent_note.name, harmonyType: p.harmony_type }
    end

    SCENT_CIRCLE_ORDER.map do |family|
      family_notes = (all_notes[family] || []).sort_by(&:name)
      note_lookup = family_notes.index_by(&:name)
      subgroups_def = FAMILY_SUBGROUPS[family] || []

      assigned_names = subgroups_def.flat_map { |sg| sg[:notes] }
      unassigned = family_notes.reject { |n| assigned_names.include?(n.name) }

      build_note = ->(n) {
        { id: n.id, name: n.name, noteType: n.note_type&.humanize,
          volatility: n.volatility&.humanize,
          slug: n.slug,
          chars: n.characteristics.to_s.split(",").map(&:strip).first(4),
          pairings: pairings_map[n.id] }
      }

      subgroups = subgroups_def.map do |sg|
        {
          name: sg[:name],
          notes: sg[:notes].filter_map { |name| note_lookup[name] ? build_note.(note_lookup[name]) : nil }
        }
      end

      if unassigned.any?
        subgroups << { name: "Other", notes: unassigned.map { |n| build_note.(n) } }
      end

      {
        family: family,
        label: family.humanize,
        color: FAMILY_COLORS[family][:fill],
        textColor: FAMILY_COLORS[family][:text],
        subgroups: subgroups
      }
    end
  end
end
