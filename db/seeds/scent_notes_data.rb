SCENT_NOTES_DATA = [
  # ============= CITRUS - TOP NOTES =============
  {
    name: "Bergamot", scent_family: :citrus, note_type: :top, cas_number: "8007-75-8",
    description: "Fresh, slightly floral citrus with a spicy edge",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Opens with a bright, sparkling citrus zest reminiscent of Earl Grey tea. Develops a subtle floral-herbaceous facet with a bittersweet depth. The dry-down reveals a soft, slightly powdery warmth unique among citrus oils.",
    characteristics: "fresh, zesty, sparkling, elegant, slightly floral, bittersweet",
    synonyms: "Bergamotte, Bergamote",
    origin: "Citrus bergamia rind, primarily Calabria, Southern Italy",
    extraction_method: "Cold pressing of the fruit rind",
    blending_tip: "The most versatile citrus in perfumery. Works as a top note brightener in virtually any composition. Pairs beautifully with florals, woods, and orientals. Use at 5-15% for a fresh opening.",
    abc_profile: { "citrus" => 70, "floral" => 15, "green" => 10, "fresh" => 5 }
  },
  {
    name: "Lemon", scent_family: :citrus, note_type: :top, cas_number: "8008-56-8",
    description: "Bright, sharp, clean citrus",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :strong,
    olfactive_profile: "An immediately recognizable, bright and sharp citrus burst. Clean, penetrating aldehydic freshness with a slightly green, peel-like undertone. Evaporates quickly leaving a faint, sweet citrus memory.",
    characteristics: "bright, sharp, clean, aldehydic, penetrating, refreshing",
    synonyms: "Citron, Limone",
    origin: "Citrus limon rind, Sicily and California",
    extraction_method: "Cold pressing of the fruit rind",
    blending_tip: "Excellent for adding immediate freshness and clean character. Best used sparingly as it can dominate. Combine with petitgrain for longer-lasting citrus effect. Blends well with lavender in cologne-type fragrances.",
    abc_profile: { "citrus" => 85, "green" => 10, "fresh" => 5 }
  },
  {
    name: "Orange", scent_family: :citrus, note_type: :top, cas_number: "8008-57-9",
    description: "Sweet, fresh citrus",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Sweet, round, and juicy citrus character. Warmer and less sharp than lemon with a pleasant, candied quality. The natural sweetness makes it approachable and comforting.",
    characteristics: "sweet, juicy, round, warm, sunny, comforting",
    synonyms: "Sweet Orange, Orange Douce",
    origin: "Citrus sinensis rind, Brazil, Florida, Mediterranean",
    extraction_method: "Cold pressing of the fruit rind",
    blending_tip: "One of the sweetest and most approachable citrus notes. Excellent bridge between citrus top notes and sweet florals or gourmand accords. Works wonderfully with cinnamon and clove in Oriental compositions.",
    abc_profile: { "citrus" => 80, "gourmand" => 10, "fresh" => 10 }
  },
  {
    name: "Grapefruit", scent_family: :citrus, note_type: :top, cas_number: "8016-20-4",
    description: "Tart, slightly bitter citrus",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :strong,
    olfactive_profile: "Bright, tart, and slightly sulphurous citrus with a distinctive bitter edge. The characteristic grapefruit freshness has a green, almost tropical quality that is invigorating and modern.",
    characteristics: "tart, bitter, refreshing, green, modern, invigorating",
    synonyms: "Pamplemousse",
    origin: "Citrus paradisi rind, Florida, Israel",
    extraction_method: "Cold pressing of the fruit rind",
    blending_tip: "Creates a modern, sporty freshness. The slight bitterness adds sophistication. Pairs well with black pepper for contemporary masculine fragrances. Use nootkatone for a more stable grapefruit effect.",
    abc_profile: { "citrus" => 75, "green" => 15, "fresh" => 10 }
  },
  {
    name: "Lime", scent_family: :citrus, note_type: :top, cas_number: "8008-26-2",
    description: "Sharp, zesty green citrus",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :strong,
    olfactive_profile: "Intensely sharp and zesty with a distinctly green, almost herbal quality. Crisper and more angular than lemon with a characteristic tart bite. Has a unique cocktail-like effervescence.",
    characteristics: "sharp, zesty, green, tart, effervescent, cocktail-like",
    synonyms: "Citron Vert, Limette",
    origin: "Citrus aurantifolia, Mexico, West Indies",
    extraction_method: "Cold pressing or steam distillation",
    blending_tip: "Adds a vibrant, cocktail-like freshness. Distilled lime has better tenacity than expressed. Essential for tropical and aquatic compositions. Pairs well with coconut and vanilla for gourmand tropical accords.",
    abc_profile: { "citrus" => 75, "green" => 15, "fresh" => 10 }
  },
  {
    name: "Mandarin", scent_family: :citrus, note_type: :top, cas_number: "8008-31-9",
    description: "Sweet, tangy citrus",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "The sweetest and most floral of all citrus oils. Delicate, tangy sweetness with an almost grape-like, slightly floral character. Has a gentle, non-aggressive freshness that appeals universally.",
    characteristics: "sweet, tangy, delicate, floral, gentle, fruity",
    synonyms: "Mandarine, Tangerine",
    origin: "Citrus reticulata rind, Italy, Spain, Brazil",
    extraction_method: "Cold pressing of the fruit rind",
    blending_tip: "The gentlest citrus note, perfect for feminine and unisex compositions. Its sweetness blends seamlessly with white florals. Red mandarin has more body than green. Excellent in chypre-fruity compositions.",
    abc_profile: { "citrus" => 70, "floral" => 15, "gourmand" => 10, "fresh" => 5 }
  },
  {
    name: "Yuzu", scent_family: :citrus, note_type: :top,
    description: "Tart, aromatic Japanese citrus",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "A complex citrus with tart grapefruit-like freshness combined with mandarin sweetness and a distinctive aromatic, almost herbal quality. Brings a refined, Japanese aesthetic to compositions.",
    characteristics: "tart, aromatic, complex, refined, herbal-citrus, elegant",
    synonyms: "Japanese Citron",
    origin: "Citrus junos, Japan and Korea",
    extraction_method: "Cold pressing or steam distillation",
    blending_tip: "Adds an unmistakable Japanese refinement. More complex than single-faceted citrus notes. Pairs exceptionally with green tea, hinoki wood, and incense for Eastern-inspired compositions.",
    abc_profile: { "citrus" => 60, "green" => 20, "spicy" => 10, "fresh" => 10 }
  },
  {
    name: "Petitgrain", scent_family: :citrus, note_type: :top, cas_number: "8014-17-3",
    description: "Green, slightly woody citrus from bitter orange leaves",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A green, slightly woody citrus note with herbaceous and slightly floral undertones. Unlike fruit-derived citrus, petitgrain has remarkable tenacity and a more complex character that bridges citrus and aromatic families.",
    characteristics: "green, woody, herbaceous, citrus-leaf, complex, lasting",
    synonyms: "Petitgrain Bigarade, Bitter Orange Leaf",
    origin: "Citrus aurantium leaves and twigs, Paraguay, France",
    extraction_method: "Steam distillation of leaves and twigs",
    blending_tip: "The secret weapon for extending citrus effects. Unlike expressed citrus oils, petitgrain has much better tenacity. Essential in colognes and fougeres. Bridges citrus top notes with woody heart notes beautifully.",
    abc_profile: { "citrus" => 40, "green" => 30, "woody" => 20, "floral" => 10 }
  },

  # ============= FLORAL - TOP/MIDDLE NOTES =============
  {
    name: "Rose", scent_family: :floral, note_type: :middle, cas_number: "8007-01-0",
    description: "Classic, rich floral",
    volatility: :medium_volatility, longevity: :long_longevity, intensity: :strong,
    olfactive_profile: "The quintessential floral note with extraordinary complexity. Rich, honeyed sweetness with green, spicy, and slightly fruity facets. Rosa damascena offers a deep, jammy richness while Rosa centifolia provides a lighter, more dewy character. The absolute has a deep, almost wine-like depth.",
    characteristics: "rich, honeyed, jammy, complex, romantic, timeless, spicy undertone",
    synonyms: "Rosa, Damask Rose, Rose de Mai, Rose Otto",
    origin: "Rosa damascena (Turkey, Bulgaria), Rosa centifolia (Grasse, France)",
    extraction_method: "Steam distillation (otto) or solvent extraction (absolute)",
    blending_tip: "The most important floral in perfumery. Rose absolute is richer and more tenacious than otto. Pairs classically with jasmine (the 'marriage of perfumery'), oud, patchouli, and sandalwood. Use Turkish rose for richness, Grasse rose for delicacy.",
    abc_profile: { "floral" => 75, "spicy" => 10, "green" => 8, "gourmand" => 7 }
  },
  {
    name: "Jasmine", scent_family: :floral, note_type: :middle, cas_number: "8022-96-6",
    description: "Intensely sweet, heady floral",
    volatility: :medium_volatility, longevity: :long_longevity, intensity: :powerful,
    olfactive_profile: "An intensely rich, sweet, and narcotic floral with animalic, indolic undertones that give it depth and sensuality. The absolute has a warm, almost fruity sweetness with a slightly green, musky base. One of the most complex and valued naturals in perfumery.",
    characteristics: "sweet, narcotic, indolic, sensual, warm, opulent, animalic",
    synonyms: "Jasmin, Jasminum",
    origin: "Jasminum grandiflorum (Grasse, India, Egypt), J. sambac (India, China)",
    extraction_method: "Solvent extraction (absolute) or enfleurage (historical)",
    blending_tip: "The queen of flowers in perfumery. Even tiny amounts add richness and sensuality to any composition. Jasmine sambac is fruitier and more tea-like. Essential in virtually all floral, oriental, and chypre compositions. Pairs magnificently with rose, sandalwood, and tuberose.",
    abc_profile: { "floral" => 65, "musk" => 15, "gourmand" => 10, "oriental" => 10 }
  },
  {
    name: "Ylang Ylang", scent_family: :floral, note_type: :middle, cas_number: "8006-81-3",
    description: "Sweet, exotic, slightly fruity floral",
    volatility: :medium_volatility, longevity: :long_longevity, intensity: :powerful,
    olfactive_profile: "Lush, exotic, and intensely sweet floral with creamy, custard-like and slightly banana-fruity facets. Extra grade is the most refined and floral, while complete grade offers a more complex, slightly medicinal character. Has a narcotic, almost jasmine-like depth.",
    characteristics: "exotic, sweet, creamy, custard-like, narcotic, tropical, banana-fruity",
    synonyms: "Ylang, Cananga",
    origin: "Cananga odorata, Madagascar, Comoros Islands, Philippines",
    extraction_method: "Steam distillation (fractional: Extra, I, II, III, Complete)",
    blending_tip: "Use Extra grade for fine fragrance, lower fractions for soaps. A little goes a long way. Essential in many oriental and floral compositions. Pairs well with vetiver, sandalwood, and jasmine. Key ingredient in classic fragrances like Chanel No. 5.",
    abc_profile: { "floral" => 60, "gourmand" => 20, "oriental" => 10, "spicy" => 10 }
  },
  {
    name: "Neroli", scent_family: :floral, note_type: :top, cas_number: "8016-38-4",
    description: "Fresh, sweet orange blossom",
    volatility: :high_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "Delicately fresh and sweet with a honeyed, slightly metallic floral character. Lighter and greener than orange blossom absolute, with a distinctive green-spicy nuance. Has an uplifting, bright quality that bridges citrus and floral families.",
    characteristics: "fresh, honeyed, green, metallic, uplifting, delicate, bright",
    synonyms: "Orange Blossom, Fleur d'Oranger",
    origin: "Citrus aurantium flowers, Tunisia, Morocco, Grasse",
    extraction_method: "Steam distillation of fresh flowers",
    blending_tip: "A cornerstone of eau de cologne compositions. Bridges citrus freshness with floral richness. Pairs classically with petitgrain and orange in hesperidic compositions. Combines beautifully with benzoin and labdanum for warmth.",
    abc_profile: { "floral" => 50, "citrus" => 25, "green" => 15, "fresh" => 10 }
  },
  {
    name: "Geranium", scent_family: :floral, note_type: :middle, cas_number: "8000-46-2",
    description: "Rose-like, minty green floral",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A rosy-green floral with a distinctive minty-herbaceous freshness and slightly fruity-citrus character. More affordable than rose but with its own unique personality. Bourbon geranium is considered the finest for its sweet, rosy fullness.",
    characteristics: "rosy, green, minty, herbaceous, fruity, versatile",
    synonyms: "Geranium Bourbon, Pelargonium, Rose Geranium",
    origin: "Pelargonium graveolens, Reunion Island (Bourbon), Egypt, China",
    extraction_method: "Steam distillation of leaves and stems",
    blending_tip: "Often called 'the poor man's rose' but valued in its own right. Excellent for adding a rosy character at lower cost. Blends beautifully with citrus notes in colognes. The green-minty facet pairs well with lavender in fougere compositions.",
    abc_profile: { "floral" => 45, "green" => 25, "fresh" => 15, "citrus" => 15 }
  },
  {
    name: "Lavender", scent_family: :floral, note_type: :middle, cas_number: "8000-28-0",
    description: "Fresh, herbaceous, slightly sweet floral",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A clean, herbaceous floral with a calming, slightly camphoraceous quality. Fine lavender from Provence has a sweeter, more refined floral character, while lavandin is more camphoraceous and powerful. The aromatic-herbaceous quality is deeply calming.",
    characteristics: "herbaceous, clean, calming, camphoraceous, aromatic, fresh, sweet",
    synonyms: "Lavande, Lavandula",
    origin: "Lavandula angustifolia, Provence France, Bulgaria, UK",
    extraction_method: "Steam distillation of flowering tops",
    blending_tip: "The backbone of fougere compositions and essential in aromatic fragrances. Pairs classically with coumarin and oakmoss. Lavender and geranium is a time-tested combination. For modern fragrances, try lavender with vanilla or tonka for a gourmand-aromatic effect.",
    abc_profile: { "floral" => 35, "fresh" => 30, "fougere" => 20, "green" => 15 }
  },
  {
    name: "Violet", scent_family: :floral, note_type: :middle,
    description: "Powdery, sweet, delicate floral",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :soft,
    olfactive_profile: "A powdery, sweet, and distinctly romantic floral with a green, slightly woody undertone. The natural absolute is extremely rare and precious; most violet character in perfumery comes from ionones. Has a nostalgic, old-fashioned elegance.",
    characteristics: "powdery, sweet, romantic, green, woody, nostalgic, elegant",
    synonyms: "Violette, Viola",
    origin: "Viola odorata, Grasse (leaf absolute); synthetic ionones for flower character",
    extraction_method: "Solvent extraction (leaf); ionones for floral facet",
    blending_tip: "Violet leaf absolute gives a green, cucumber-like character. Violet flower character is achieved with alpha-isomethyl ionone and related molecules. Pairs beautifully with iris for a powdery effect. Essential in classic feminine and vintage-style compositions.",
    abc_profile: { "floral" => 50, "woody" => 20, "green" => 20, "musk" => 10 }
  },
  {
    name: "Tuberose", scent_family: :floral, note_type: :middle, cas_number: "8024-55-3",
    description: "Rich, creamy, intensely sweet floral",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :powerful,
    olfactive_profile: "One of the most intense and opulent flowers in perfumery. Overwhelmingly rich, creamy-sweet with a buttery, slightly rubbery quality that some find narcotic. Has a waxy, jasmine-like depth with an almost medicinal edge. The headspace is intoxicating.",
    characteristics: "opulent, creamy, buttery, narcotic, waxy, intense, white-floral",
    synonyms: "Tubereuse, Rajanigandha",
    origin: "Polianthes tuberosa, India, Morocco, Grasse",
    extraction_method: "Solvent extraction (absolute) or CO2 extraction",
    blending_tip: "The most opulent of all white florals. Use sparingly — it can overwhelm a composition. Pairs magnificently with gardenia and ylang ylang for an ultra-rich white floral bouquet. Tuberose and sandalwood is a classic combination in Indian perfumery.",
    abc_profile: { "floral" => 70, "gourmand" => 15, "musk" => 10, "oriental" => 5 }
  },
  {
    name: "Iris", scent_family: :floral, note_type: :middle,
    description: "Powdery, elegant, slightly earthy floral",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :soft,
    olfactive_profile: "Extraordinarily refined and powdery with a cool, earthy-rooty character. Iris butter (orris) is one of the most expensive raw materials in perfumery. Has a cold, sophisticated elegance with a slightly violet-like, suede-like quality. The ultimate symbol of luxury in fragrance.",
    characteristics: "powdery, earthy, rooty, elegant, cold, sophisticated, suede-like",
    synonyms: "Orris, Orris Root, Iris Pallida, Iris Germanica",
    origin: "Iris pallida/germanica rhizomes, Florence Italy (aged 3+ years)",
    extraction_method: "Steam distillation of aged/dried rhizomes (orris butter/concrete)",
    blending_tip: "The costliest natural in perfumery (orris butter ~$50,000/kg). Even small amounts add extraordinary refinement and powdery sophistication. Pairs elegantly with violet, rose, and vetiver. The backbone of many luxury compositions. Synthetic alternatives: Irival, Orris pure.",
    abc_profile: { "floral" => 35, "woody" => 30, "musk" => 20, "amber" => 15 }
  },
  {
    name: "Lily of the Valley", scent_family: :floral, note_type: :middle,
    description: "Fresh, green, delicate floral",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A bright, fresh, and distinctly green floral that evokes springtime meadows. Cannot be extracted from the natural flower, so achieved entirely through synthetic compositions (mainly hydroxycitronellal, Lilial alternatives, Lyral alternatives). Light and dewy with a watery freshness.",
    characteristics: "fresh, green, dewy, springtime, watery, bright, innocent",
    synonyms: "Muguet, Maiglöckchen, Convallaria",
    origin: "Convallaria majalis (no natural extract available; reconstructed synthetically)",
    extraction_method: "Synthetic reconstruction (no natural extraction possible)",
    blending_tip: "One of the 'big three' floral themes (with rose and jasmine). Built entirely from synthetics like hydroxycitronellal, Lyral alternatives, and green notes. Pairs with rose for a classic floral bouquet. Essential in fresh floral and green compositions.",
    abc_profile: { "floral" => 50, "green" => 25, "fresh" => 15, "aquatic" => 10 }
  },
  {
    name: "Magnolia", scent_family: :floral, note_type: :middle,
    description: "Creamy, lemony, champagne-like floral",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A creamy, lemony floral with a champagne-like effervescence. Has a unique character that is both fruity and floral, with a slightly powdery, magnolia-specific quality. Modern and elegant with a fresh, luminous quality.",
    characteristics: "creamy, lemony, champagne-like, luminous, fruity-floral, modern",
    synonyms: "Magnolia Flower, Magnolia Alba",
    origin: "Magnolia species, China, Japan",
    extraction_method: "CO2 extraction or headspace technology; mostly reconstructed",
    blending_tip: "A modern, trending floral note. Its lemony-champagne quality adds brightness and freshness to floral compositions. Pairs well with peony, freesia, and white tea for contemporary feminine fragrances.",
    abc_profile: { "floral" => 55, "citrus" => 20, "fresh" => 15, "gourmand" => 10 }
  },
  {
    name: "Osmanthus", scent_family: :floral, note_type: :middle,
    description: "Fruity, apricot-like, leathery floral",
    volatility: :medium_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A unique floral with a distinctive apricot-fruity, slightly leathery character. The absolute has a suede-like, velvety richness with wine-like and dried-fruit facets. Bridges floral and fruity-leather families in an unusual way.",
    characteristics: "apricot-fruity, leathery, suede-like, velvety, wine-like, dried-fruit",
    synonyms: "Sweet Olive, Gui Hua, Kinmokusei",
    origin: "Osmanthus fragrans, China",
    extraction_method: "Solvent extraction (absolute) or CO2",
    blending_tip: "Adds a unique fruity-leathery facet impossible to achieve with other materials. Pairs beautifully with oud, leather, and dried-fruit accords. The apricot facet bridges with fruity notes. A favorite in niche and luxury perfumery.",
    abc_profile: { "floral" => 40, "gourmand" => 25, "woody" => 20, "oriental" => 15 }
  },

  # ============= FRESH/GREEN - TOP NOTES =============
  {
    name: "Peppermint", scent_family: :fresh, note_type: :top, cas_number: "8006-90-4",
    description: "Intensely cool, camphoraceous, sharp mentholic freshness",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :strong,
    olfactive_profile: "Intensely cool and refreshing with a sharp, clean mentholic bite. More camphoraceous and medicinal than spearmint. The high menthol content creates an immediate, almost icy cooling sensation. A powerhouse ingredient that must be used with restraint.",
    characteristics: "cool, mentholic, camphoraceous, sharp, icy, medicinal, refreshing",
    synonyms: "Mentha piperita, Menthe Poivrée",
    origin: "Mentha piperita, USA (Pacific Northwest, Midwest), India",
    extraction_method: "Steam distillation of aerial parts",
    blending_tip: "Use very sparingly — a trace creates bracing freshness, too much overwhelms everything. Essential in fougere compositions alongside coumarin and lavender. Works in small doses with chocolate and vanilla for gourmand twists.",
    abc_profile: { "fresh" => 75, "green" => 15, "spicy" => 10 }
  },
  {
    name: "Spearmint", scent_family: :fresh, note_type: :top, cas_number: "8008-79-5",
    description: "Sweet, green, gently cool herbal mint",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Sweeter and greener than peppermint with a gentler cooling effect. The carvone-rich character provides a naturally sweet, herbal-minty quality without the harsh menthol bite. More refined and versatile for fine fragrance than peppermint.",
    characteristics: "sweet, green, cool, herbal, gentle, fresh, leafy",
    synonyms: "Mentha spicata, Garden Mint, Menthe Verte",
    origin: "Mentha spicata, USA, Mediterranean, India",
    extraction_method: "Steam distillation of aerial parts",
    blending_tip: "The perfumer's mint — sweeter and less aggressive than peppermint. Better suited for fine fragrance. Pairs beautifully with lavender, basil, and green tea. Excellent in fresh aromatic and green compositions.",
    abc_profile: { "fresh" => 60, "green" => 30, "spicy" => 10 }
  },
  {
    name: "Eucalyptus", scent_family: :fresh, note_type: :top, cas_number: "8000-48-4",
    description: "Clean, camphoraceous, medicinal",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :strong,
    olfactive_profile: "Clean, sharp, and distinctly camphoraceous with a medicinal-fresh quality. The cineole-rich character provides an immediately recognizable herbal freshness. Eucalyptus radiata is softer than E. globulus.",
    characteristics: "camphoraceous, clean, medicinal, herbal, sharp, bracing",
    synonyms: "Eucalyptol",
    origin: "Eucalyptus globulus/radiata, Australia, China, Portugal",
    extraction_method: "Steam distillation of leaves",
    blending_tip: "Adds a bracing freshness to aromatic compositions. Use E. radiata for finer fragrances. Small amounts can add interesting lift to unexpected compositions. Pairs with pine and rosemary in forest-themed accords.",
    abc_profile: { "fresh" => 65, "green" => 20, "woody" => 10, "spicy" => 5 }
  },
  {
    name: "Green Tea", scent_family: :green, note_type: :top,
    description: "Light, fresh, slightly grassy",
    volatility: :medium_volatility, longevity: :short_longevity, intensity: :soft,
    olfactive_profile: "A light, transparent, and slightly grassy-green note with a delicate, calming quality. Has a watery freshness with a subtle vegetal character. The epitome of understated elegance in modern perfumery.",
    characteristics: "light, transparent, grassy, calming, watery, understated, zen",
    synonyms: "The Vert, Matcha",
    origin: "Camellia sinensis (reconstructed in perfumery)",
    extraction_method: "Synthetic reconstruction; headspace inspired",
    blending_tip: "Creates a zen-like, calming freshness. Excellent for minimalist, transparent compositions. Pairs with citrus and light florals for clean, modern fragrances. Popularized by Bvlgari Eau Parfumee au The Vert.",
    abc_profile: { "green" => 50, "fresh" => 25, "aquatic" => 15, "floral" => 10 }
  },
  {
    name: "Basil", scent_family: :green, note_type: :top, cas_number: "8015-73-4",
    description: "Sweet, herbal, slightly spicy green",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Sweet, herbal-green with a distinctive spicy-anise quality. The linalool-rich (sweet basil) type is preferred in perfumery over the methyl chavicol type. Has an aromatic, almost clove-like warmth beneath the green freshness.",
    characteristics: "herbal, sweet, anise-like, spicy, green, aromatic, warm",
    synonyms: "Basilic, Sweet Basil",
    origin: "Ocimum basilicum, Egypt, Comoros, Vietnam",
    extraction_method: "Steam distillation of aerial parts",
    blending_tip: "Adds an interesting herbal-spicy lift to compositions. Use the linalool chemotype for fine fragrance. Pairs with citrus for Mediterranean-inspired accords. Try with bergamot and vetiver for aromatic freshness.",
    abc_profile: { "green" => 40, "spicy" => 30, "fresh" => 20, "floral" => 10 }
  },
  {
    name: "Galbanum", scent_family: :green, note_type: :top, cas_number: "9000-24-2",
    description: "Intensely green, sharp, leafy",
    volatility: :high_volatility, longevity: :medium_longevity, intensity: :powerful,
    olfactive_profile: "One of the most intensely green materials in perfumery. Sharp, leafy, and slightly balsamic with a distinctive freshly-cut stem character. Can be harsh in large amounts but adds incomparable green freshness in small doses.",
    characteristics: "intensely green, sharp, leafy, balsamic, stem-like, powerful, bitter",
    synonyms: "Galbanum Resin",
    origin: "Ferula galbaniflua resin, Iran, Turkey",
    extraction_method: "Steam distillation of resin or solvent extraction",
    blending_tip: "The definitive green note. Even 0.5-1% transforms a composition. Essential in classic green florals (Vent Vert, Chanel No. 19). Pairs beautifully with hyacinth, violet leaf, and iris. Use restraint — it's extremely powerful.",
    abc_profile: { "green" => 75, "fresh" => 10, "woody" => 10, "oriental" => 5 }
  },

  # ============= SPICY - MIDDLE NOTES =============
  {
    name: "Cinnamon", scent_family: :spicy, note_type: :middle, cas_number: "8015-91-6",
    description: "Warm, sweet, spicy",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "Warm, sweet, and powerfully spicy with a distinctive baked-goods quality. Cinnamon bark is hotter and more pungent than cinnamon leaf. The warmth is enveloping and comforting with a slight clove-like nuance.",
    characteristics: "warm, sweet, hot, baked-goods, comforting, pungent",
    synonyms: "Cannelle, Cinnamomum",
    origin: "Cinnamomum zeylanicum (Ceylon), C. cassia (Chinese), Sri Lanka, China",
    extraction_method: "Steam distillation of bark or leaf",
    blending_tip: "A potent spice — use very sparingly (cinnamaldehyde is a strong sensitizer). Cinnamon leaf is safer than bark. Pairs classically with orange, clove, and vanilla in Oriental compositions. Key ingredient in many holiday and gourmand fragrances.",
    abc_profile: { "spicy" => 70, "gourmand" => 15, "oriental" => 10, "woody" => 5 }
  },
  {
    name: "Clove", scent_family: :spicy, note_type: :middle, cas_number: "8000-34-8",
    description: "Warm, aromatic, slightly medicinal spice",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "Warm, aromatic, and powerfully spicy with a distinctive eugenol-rich character. Has a slightly medicinal, dental-like quality at high concentrations. The bud oil is considered finest for perfumery with its spicy-floral nuance.",
    characteristics: "warm, aromatic, spicy, medicinal, eugenol-rich, dental, floral-spicy",
    synonyms: "Clou de Girofle, Syzygium",
    origin: "Syzygium aromaticum buds, Madagascar, Indonesia, Zanzibar",
    extraction_method: "Steam distillation of buds (preferred), stems, or leaves",
    blending_tip: "The most used spice in perfumery alongside cinnamon. Bud oil is finest. Pairs classically with rose in carnation accords (eugenol is key to carnation). Essential in Oriental, spicy, and masculine compositions. Use with care — eugenol is a sensitizer.",
    abc_profile: { "spicy" => 65, "floral" => 15, "oriental" => 10, "woody" => 10 }
  },
  {
    name: "Black Pepper", scent_family: :spicy, note_type: :middle, cas_number: "8006-82-4",
    description: "Sharp, warm, dry spice",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "Dry, warm, and sharply spicy with a distinctive peppery-woody character. Unlike other spices, black pepper adds a dry heat rather than sweet warmth. Has a slightly green, terpenic quality that adds modern freshness to compositions.",
    characteristics: "dry, warm, peppery, woody, sharp, modern, terpenic",
    synonyms: "Poivre Noir, Piper Nigrum",
    origin: "Piper nigrum, India (Malabar), Vietnam, Madagascar",
    extraction_method: "Steam distillation or CO2 extraction of dried fruits",
    blending_tip: "Adds modern, dry spiciness without sweetness. CO2 extract is more natural-smelling. Pairs excellently with citrus and grapefruit for contemporary fragrances. A favorite in modern niche perfumery for its dry, sophisticated heat.",
    abc_profile: { "spicy" => 60, "woody" => 20, "fresh" => 10, "green" => 10 }
  },
  {
    name: "Cardamom", scent_family: :spicy, note_type: :middle, cas_number: "8000-66-6",
    description: "Warm, aromatic, slightly sweet spice",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "Complex, aromatic spice with eucalyptus-like freshness combined with warm, slightly sweet, camphorous quality. One of the most elegant spices with a refined, almost citrusy lift. Has both warming and cooling aspects.",
    characteristics: "aromatic, warm-cool, camphoraceous, elegant, citrusy, refined",
    synonyms: "Cardamome, Elettaria",
    origin: "Elettaria cardamomum, Guatemala, India, Sri Lanka",
    extraction_method: "Steam distillation or CO2 extraction of seeds",
    blending_tip: "The most refined of all spice notes. Adds elegant warmth with a fresh lift. Pairs beautifully with rose and oud in Middle Eastern-inspired compositions. The eucalyptus facet means it also works in fresh aromatic fragrances.",
    abc_profile: { "spicy" => 50, "fresh" => 20, "citrus" => 15, "woody" => 15 }
  },
  {
    name: "Nutmeg", scent_family: :spicy, note_type: :middle, cas_number: "8008-45-5",
    description: "Warm, sweet, aromatic spice",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "Sweet, warm, and richly aromatic with a distinctive baked-spice quality. Has a slightly woody-resinous undertone and a myristicin-driven warmth that is both comforting and sensual.",
    characteristics: "sweet, warm, baked-spice, woody, comforting, sensual, rich",
    synonyms: "Muscade, Noix de Muscade",
    origin: "Myristica fragrans, Indonesia (Banda Islands), Grenada",
    extraction_method: "Steam distillation of seeds",
    blending_tip: "Warmer and sweeter than pepper, less sharp than cinnamon. Pairs well with vanilla, amber, and woody notes for gourmand-spicy effects. Traditional ingredient in masculine fougere and Oriental compositions.",
    abc_profile: { "spicy" => 55, "gourmand" => 20, "woody" => 15, "oriental" => 10 }
  },
  {
    name: "Ginger", scent_family: :spicy, note_type: :top, cas_number: "8007-08-7",
    description: "Fresh, warm, slightly lemony spice",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Fresh, warm, and lemony with a distinctive zesty-spicy bite. Unique among spices for its bright, citrus-like freshness combined with spicy warmth. CO2 extract captures the fresh, rhizome-like character better than distilled oil.",
    characteristics: "fresh, warm, lemony, zesty, bright, rhizome-like, clean-spicy",
    synonyms: "Gingembre, Zingiber",
    origin: "Zingiber officinale, China, India, Jamaica, Nigeria",
    extraction_method: "Steam distillation or CO2 extraction of fresh/dried rhizomes",
    blending_tip: "The freshest of all spice notes. Bridges citrus and spice families. CO2 extract has the truest ginger character. Pairs with lime for a modern citrus-spicy effect. Excellent in both masculine and feminine contemporary fragrances.",
    abc_profile: { "spicy" => 45, "citrus" => 25, "fresh" => 20, "green" => 10 }
  },
  {
    name: "Saffron", scent_family: :spicy, note_type: :middle, cas_number: "8022-21-7",
    description: "Warm, leathery, metallic, honey-like",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :powerful,
    olfactive_profile: "Rich, warm, and distinctly metallic-leathery with a honey-like sweetness and a slight hay-like quality. One of the most luxurious spice notes with an unmistakable character that evokes Middle Eastern opulence.",
    characteristics: "metallic, leathery, honey-like, hay, luxurious, opulent, Middle Eastern",
    synonyms: "Safran, Crocus",
    origin: "Crocus sativus stigmas, Iran, Kashmir, Spain",
    extraction_method: "CO2 extraction or absolute; often reconstructed with safranal",
    blending_tip: "One of the most trending ingredients in modern luxury perfumery. Pairs magnificently with oud, rose, and amber. The metallic-leathery facet adds instant luxury. Use safranal as a key building block. A little goes a very long way.",
    abc_profile: { "spicy" => 40, "oriental" => 25, "gourmand" => 20, "amber" => 15 }
  },
  {
    name: "Pink Pepper", scent_family: :spicy, note_type: :top, cas_number: "68650-39-5",
    description: "Rosy, slightly sweet peppery spice",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "A delicate, rosy-peppery spice with a distinctly feminine character. Less harsh than black pepper with a sweet, almost berry-like quality. Has a fresh, slightly woody-resinous undertone that adds sparkle and elegance.",
    characteristics: "rosy, sweet-peppery, feminine, sparkling, berry-like, elegant",
    synonyms: "Baie Rose, Schinus",
    origin: "Schinus molle/S. terebinthifolius, Brazil, Reunion Island",
    extraction_method: "CO2 extraction or steam distillation of berries",
    blending_tip: "The most feminine spice note. Adds sparkling, rosy warmth. Pairs beautifully with rose, raspberry, and citrus. A signature ingredient in many modern feminine fragrances. Excellent for adding subtle complexity to floral compositions.",
    abc_profile: { "spicy" => 40, "floral" => 25, "citrus" => 20, "fresh" => 15 }
  },

  # ============= WOODY - BASE NOTES =============
  {
    name: "Sandalwood", scent_family: :woody, note_type: :base, cas_number: "8006-87-9",
    description: "Creamy, warm, milky wood",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "The ultimate creamy, warm, milky wood with an almost skin-like softness. Indian (Mysore) sandalwood is considered the finest with its deep, sweet, buttery character. Australian sandalwood is drier and less complex. The scent evolves slowly, becoming increasingly skin-like.",
    characteristics: "creamy, milky, buttery, warm, skin-like, soft, enveloping, sacred",
    synonyms: "Santal, Santalum",
    origin: "Santalum album (India, Mysore — endangered), S. spicatum (Australia), S. austrocaledonicum (New Caledonia)",
    extraction_method: "Steam distillation of heartwood (tree must be 30+ years old)",
    blending_tip: "The most important wood in perfumery. Unmatched as a soft, creamy base. Blends with virtually everything and enhances other materials. Pairs classically with rose (iconic combination), jasmine, and patchouli. Mysore sandalwood is now extremely rare — use sustainably sourced alternatives.",
    abc_profile: { "woody" => 70, "musk" => 15, "oriental" => 10, "gourmand" => 5 }
  },
  {
    name: "Cedarwood", scent_family: :woody, note_type: :base, cas_number: "8000-27-9",
    description: "Dry, warm, pencil-shaving woody",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "Dry, warm, and distinctly woody with the characteristic pencil-shaving quality. Virginia cedar is sharper and more pencil-like, while Atlas cedar is softer and more creamy. Texas cedar has a smoky quality. All provide excellent fixative properties.",
    characteristics: "dry, warm, pencil-like, sharp, clean-woody, fixative",
    synonyms: "Cedre, Cedar",
    origin: "Juniperus virginiana (Virginia), Cedrus atlantica (Atlas, Morocco), Juniperus mexicana (Texas)",
    extraction_method: "Steam distillation of wood or sawdust",
    blending_tip: "One of the most versatile and affordable woody notes. Atlas cedar is preferred for fine fragrance. Virginia cedar for a sharper, more masculine effect. Pairs with vetiver, bergamot, and iris. Essential base note in countless compositions.",
    abc_profile: { "woody" => 80, "fresh" => 10, "amber" => 10 }
  },
  {
    name: "Vetiver", scent_family: :woody, note_type: :base, cas_number: "8016-96-4",
    description: "Earthy, smoky, slightly sweet root",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "A complex, earthy root oil with smoky, slightly sweet, and slightly green facets. Haitian vetiver is cleaner and smoother, while Javanese/Indian is more smoky and earthy. Has an incredible depth and complexity that unfolds over hours on skin. The ultimate masculine base note.",
    characteristics: "earthy, smoky, rooty, complex, green, masculine, deep",
    synonyms: "Vetyver, Vetiveria, Khus",
    origin: "Chrysopogon zizanioides roots, Haiti, Java, Reunion Island, India",
    extraction_method: "Steam distillation of roots (dried or fresh)",
    blending_tip: "The perfumer's pencil — vetiver can appear in virtually any fragrance family. Haitian vetiver for clean, refined compositions; Javanese for smoky depth. Pairs classically with grapefruit (Guerlain Vetiver). Also extraordinary with iris, bergamot, and citrus.",
    abc_profile: { "woody" => 55, "green" => 20, "amber" => 15, "fresh" => 10 }
  },
  {
    name: "Patchouli", scent_family: :woody, note_type: :base, cas_number: "8014-09-3",
    description: "Earthy, dark, rich, slightly sweet",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :strong,
    olfactive_profile: "Dark, earthy, and richly complex with musty, slightly sweet, and chocolate-like facets. Aged patchouli becomes smoother and more wine-like. Has a distinctive camphoraceous quality when fresh that mellows with time. One of the few oils that improves with age.",
    characteristics: "earthy, dark, rich, musty, chocolate-like, hippie, aged-wine",
    synonyms: "Patchouly, Pogostemon",
    origin: "Pogostemon cablin, Indonesia (Sulawesi), India, Philippines",
    extraction_method: "Steam distillation of dried, fermented leaves",
    blending_tip: "Extremely tenacious and one of the best fixatives. Aged patchouli (3-5 years) is far superior. Pairs magnificently with rose (foundation of chypre), vanilla, and coumarin. Essential in oriental, chypre, and many modern compositions. Molecular distillation produces a cleaner, refined version.",
    abc_profile: { "woody" => 50, "oriental" => 20, "gourmand" => 15, "chypre" => 15 }
  },
  {
    name: "Oud", scent_family: :woody, note_type: :base,
    description: "Complex, smoky, animalic, precious wood",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :powerful,
    olfactive_profile: "Extraordinarily complex and multifaceted. Wild oud has a deep, barnyard-animalic quality with smoky, leathery, and slightly sweet facets. Cultivated oud tends to be softer and more woody-sweet. Each origin (Cambodi, Hindi, Thai, Maroke) has a distinctive character. The most expensive raw material in perfumery.",
    characteristics: "complex, smoky, animalic, leathery, precious, deep, barnyard, medicinal",
    synonyms: "Agarwood, Aloeswood, Oudh, Bois d'Agar",
    origin: "Aquilaria species (infected heartwood), Cambodia, India, Laos, Thailand, Malaysia",
    extraction_method: "Steam distillation or CO2 extraction of infected heartwood",
    blending_tip: "The most precious wood in perfumery. Cambodian oud is fruity-sweet, Indian oud is animalic-leathery, Thai oud is herbaceous. Pairs classically with rose and saffron in Middle Eastern perfumery. A single drop transforms a composition. Synthetic oud (Javanol, Cashmeran Wood) offers affordable alternatives.",
    abc_profile: { "woody" => 45, "oriental" => 20, "musk" => 15, "spicy" => 10, "amber" => 10 }
  },
  {
    name: "Guaiac Wood", scent_family: :woody, note_type: :base, cas_number: "8016-23-7",
    description: "Smoky, rosy, slightly sweet wood",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A smoky, slightly rosy wood with a tea-like, creamy quality. Softer and more refined than most woody notes. Has a unique smoky-sweet character that bridges woody and floral families. Excellent fixative properties.",
    characteristics: "smoky, rosy, tea-like, creamy, refined, smoky-sweet",
    synonyms: "Gaiac, Bulnesia",
    origin: "Bulnesia sarmientoi, Paraguay, Argentina (CITES listed)",
    extraction_method: "Steam distillation of heartwood",
    blending_tip: "A beautiful smoky-rosy wood that adds refinement. Use with care due to sustainability concerns (CITES). Pairs with rose and violet for a smoky-floral effect. Excellent in compositions where you want smoke without the heaviness of birch tar.",
    abc_profile: { "woody" => 60, "floral" => 20, "oriental" => 10, "fresh" => 10 }
  },
  {
    name: "Birch", scent_family: :woody, note_type: :base, cas_number: "8001-88-5",
    description: "Smoky, tarry, leathery wood",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :strong,
    olfactive_profile: "A distinctive smoky, tarry, leathery character with a campfire-like quality. Birch tar has a strong, animalistic presence that is the foundation of leather accords in perfumery. Rectified birch tar is cleaner but retains the essential smoky-leather character.",
    characteristics: "smoky, tarry, leathery, campfire, animalistic, raw",
    synonyms: "Bouleau, Birch Tar",
    origin: "Betula lenta (sweet birch), B. pendula, Russia, North America",
    extraction_method: "Dry distillation of bark (tar), or steam distillation (oil)",
    blending_tip: "Essential for Russian leather accords. Tiny amounts add smoky depth. Pairs with tobacco, castoreum, and labdanum for leather effects. Use rectified version for cleaner results. Key in Cuir de Russie-type compositions.",
    abc_profile: { "woody" => 50, "amber" => 20, "musk" => 15, "spicy" => 15 }
  },
  {
    name: "Pine", scent_family: :woody, note_type: :top, cas_number: "8002-09-3",
    description: "Fresh, resinous, clean coniferous",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Fresh, resinous, and distinctly coniferous with a clean, outdoor quality. Scotch pine has a sharp, turpentine-like freshness while Siberian pine is softer and more balsamic. Evokes forest walks and clean mountain air.",
    characteristics: "resinous, coniferous, fresh, outdoor, clean, turpentine-like, forest",
    synonyms: "Pin, Scots Pine, Sylvestris",
    origin: "Pinus sylvestris (Scotch pine), P. sibirica, Europe, Russia",
    extraction_method: "Steam distillation of needles",
    blending_tip: "Adds a fresh, outdoor quality to compositions. Pairs with eucalyptus and rosemary for forest accords. Try with lavender and fir for winter-themed fragrances. The resinous quality also bridges with frankincense and elemi.",
    abc_profile: { "woody" => 45, "fresh" => 35, "green" => 15, "oriental" => 5 }
  },

  # ============= ORIENTAL/AMBER - BASE NOTES =============
  {
    name: "Vanilla", scent_family: :oriental, note_type: :base, cas_number: "8024-06-4",
    description: "Sweet, warm, comforting",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :strong,
    olfactive_profile: "The most universally loved scent — sweet, warm, creamy, and deeply comforting. Natural vanilla absolute has a complex, rum-like richness with smoky, leathery, and balsamic facets beyond simple sweetness. Madagascar bourbon vanilla is considered the gold standard.",
    characteristics: "sweet, warm, creamy, comforting, balsamic, rum-like, universal",
    synonyms: "Vanille, Vanilla Planifolia",
    origin: "Vanilla planifolia pods, Madagascar (Bourbon), Tahiti, Mexico, Uganda",
    extraction_method: "Solvent extraction of cured pods (absolute); CO2 extraction",
    blending_tip: "The most used base note in modern perfumery. Natural absolute is far more complex than vanillin. Pairs with tonka bean for coumarin-vanilla warmth. Essential in Oriental, gourmand, and many modern compositions. Try with oud or tobacco for sophisticated effects.",
    abc_profile: { "gourmand" => 50, "oriental" => 30, "amber" => 15, "musk" => 5 }
  },
  {
    name: "Benzoin", scent_family: :oriental, note_type: :base, cas_number: "9000-05-9",
    description: "Sweet, warm, vanilla-balsamic",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "Sweet, warm, and richly balsamic with a vanilla-like quality and a distinctive almond-cinnamic undertone. Siam benzoin is sweeter and more vanilla-like, while Sumatra benzoin has a more pronounced styrax-like, slightly spicy character.",
    characteristics: "sweet, balsamic, vanilla-like, almond, warm, resinous, amber",
    synonyms: "Benjamin, Styrax Benzoin",
    origin: "Styrax tonkinensis (Siam, Laos), S. benzoin (Sumatra, Indonesia)",
    extraction_method: "Solvent extraction of oleoresin",
    blending_tip: "Excellent fixative and sweetener for base accords. A key ingredient in amber accords (benzoin + labdanum + vanillin). Siam benzoin for sweeter compositions, Sumatra for more complex ones. Pairs with frankincense, myrrh, and vanilla.",
    abc_profile: { "oriental" => 45, "amber" => 25, "gourmand" => 20, "woody" => 10 }
  },
  {
    name: "Frankincense", scent_family: :oriental, note_type: :base, cas_number: "8016-36-2",
    description: "Resinous, warm, slightly citrusy",
    volatility: :medium_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A complex resinous note with a fresh, slightly citrusy-terpenic top and a warm, balsamic-churchy base. The CO2 extract captures a brighter, more complete character. Sacra frankincense is the most prized with its silvery, lemony quality.",
    characteristics: "resinous, sacred, citrusy, warm, balsamic, churchy, meditative",
    synonyms: "Olibanum, Encens, Boswellia",
    origin: "Boswellia sacra (Oman), B. carterii (Somalia), B. serrata (India)",
    extraction_method: "Steam distillation or CO2 extraction of oleoresin",
    blending_tip: "The most spiritual of all perfumery materials. The citrusy top note bridges with bergamot. Pairs magnificently with myrrh, sandalwood, and rose. Essential in incense accords. CO2 extract is superior to distilled oil. Try with iris for a sophisticated, silvery effect.",
    abc_profile: { "oriental" => 45, "citrus" => 20, "woody" => 20, "amber" => 15 }
  },
  {
    name: "Myrrh", scent_family: :oriental, note_type: :base, cas_number: "9000-45-7",
    description: "Warm, balsamic, slightly medicinal resin",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "Warm, balsamic, and slightly medicinal-bitter resin with an anisic, liquorice-like quality. Darker and earthier than frankincense. Opopanax (sweet myrrh) is softer and sweeter. Has a deep, meditative quality that grounds compositions.",
    characteristics: "warm, balsamic, medicinal, bitter, anisic, dark, grounding",
    synonyms: "Myrrhe, Commiphora",
    origin: "Commiphora myrrha (Somalia, Ethiopia), C. guidottii (opopanax)",
    extraction_method: "Steam distillation or CO2 extraction of oleoresin",
    blending_tip: "Pairs classically with frankincense for sacred/incense accords. Opopanax (sweet myrrh) is more versatile for fine perfumery. Adds depth and mystery to Oriental compositions. Combine with labdanum and vanilla for rich amber effects.",
    abc_profile: { "oriental" => 50, "amber" => 25, "spicy" => 15, "woody" => 10 }
  },
  {
    name: "Labdanum", scent_family: :amber, note_type: :base, cas_number: "8016-26-0",
    description: "Rich, ambery, leathery, slightly sweet",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :strong,
    olfactive_profile: "Rich, warm, and deeply ambery with a distinctive leathery, slightly sweet quality. The absolute has a complex, animalistic depth with honey-like, smoky, and herbal facets. One of the most important materials for amber accords.",
    characteristics: "ambery, leathery, warm, rich, animalic, honey-like, smoky",
    synonyms: "Cistus, Rock Rose, Ciste",
    origin: "Cistus ladanifer resin, Spain, Portugal, Crete",
    extraction_method: "Solvent extraction (absolute) or steam distillation of crude gum",
    blending_tip: "The foundation of amber accords (labdanum + vanillin + benzoin). Has an animalic quality that replaces ambergris in many formulations. Pairs with vanilla, bergamot, and florals. Essential in Oriental, amber, and leather compositions.",
    abc_profile: { "amber" => 55, "oriental" => 20, "musk" => 15, "woody" => 10 }
  },
  {
    name: "Tonka Bean", scent_family: :oriental, note_type: :base, cas_number: "8046-22-8",
    description: "Warm, sweet, hay-like, almond",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "Sweet, warm, and uniquely hay-like with coumarin-driven character. Rich almond-like quality with tobacco, caramel, and dried-hay facets. The absolute is a thick, viscous material with extraordinary depth and sweetness.",
    characteristics: "sweet, hay-like, coumarin, almond, tobacco, caramel, warm",
    synonyms: "Feve Tonka, Dipteryx",
    origin: "Dipteryx odorata seeds, Venezuela, Brazil, Guyana",
    extraction_method: "Solvent extraction of macerated seeds (absolute)",
    blending_tip: "The natural source of coumarin. Adds a sweet, hay-like warmth that is more complex than synthetic coumarin alone. Pairs with lavender (fougere), vanilla (Oriental), and tobacco (leather). Essential in many masculine and unisex compositions.",
    abc_profile: { "oriental" => 35, "gourmand" => 30, "fougere" => 20, "amber" => 15 }
  },

  # ============= MUSK - BASE NOTES =============
  {
    name: "White Musk", scent_family: :musk, note_type: :base,
    description: "Clean, soft, powdery musk",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :soft,
    olfactive_profile: "Clean, soft, and powdery with a skin-like, intimate quality. Modern white musks are synthetic molecules that create a sense of closeness and warmth. Unlike historical animal musks, white musks are clean and laundry-like.",
    characteristics: "clean, soft, powdery, skin-like, intimate, laundry-like, warm",
    synonyms: "Musc Blanc, Synthetic Musk",
    origin: "Synthetic (Galaxolide, Habanolide, Helvetolide, Muscone, Ethylene Brassylate)",
    extraction_method: "Synthetic production",
    blending_tip: "The most important base note category in modern perfumery. Creates a sense of skin closeness and warmth. Blends with virtually everything. Use multiple musks together for a richer, more natural effect. Essential for making fragrances 'wearable' and intimate.",
    abc_profile: { "musk" => 80, "fresh" => 10, "floral" => 10 }
  },
  {
    name: "Ambrette Seed", scent_family: :musk, note_type: :base, cas_number: "8015-62-1",
    description: "Musky, floral, slightly fatty",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "The only natural plant-based musk. Rich, wine-like, and musky with a floral, slightly fatty quality. CO2 extract is considered superior to distilled oil. Develops a beautiful, soft, skin-like character on dry-down.",
    characteristics: "musky, wine-like, floral, fatty, natural, skin-like, luxurious",
    synonyms: "Ambrette, Musc Vegetal, Musk Mallow",
    origin: "Abelmoschus moschatus seeds, India, Ecuador",
    extraction_method: "CO2 extraction or steam distillation of seeds",
    blending_tip: "The finest natural musk alternative. Much more expensive than synthetic musks but provides an incomparable natural musky quality. CO2 extract is preferred. Pairs with florals and woods for a natural skin-like base. Key in clean, natural-oriented perfumery.",
    abc_profile: { "musk" => 60, "floral" => 20, "woody" => 10, "gourmand" => 10 }
  },

  # ============= GOURMAND - MIDDLE/BASE NOTES =============
  {
    name: "Cocoa", scent_family: :gourmand, note_type: :middle,
    description: "Rich, warm, bitter-sweet chocolate",
    volatility: :low_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "Rich, warm, and distinctive cocoa-chocolate character with a bitter-sweet, slightly roasted quality. The absolute captures the deep, complex character of cocoa with earthy, slightly fermented nuances.",
    characteristics: "chocolate, bitter-sweet, roasted, warm, indulgent, earthy",
    synonyms: "Cacao, Chocolate",
    origin: "Theobroma cacao, Ivory Coast, Ghana, Ecuador",
    extraction_method: "CO2 extraction or absolute from roasted beans",
    blending_tip: "Adds a gourmand chocolate character. Works in Oriental and gourmand compositions. Pairs with vanilla, coffee, and tonka bean. Use cocoa absolute for a more refined, less sweet character than chocolate fragrance oils.",
    abc_profile: { "gourmand" => 70, "oriental" => 15, "woody" => 10, "spicy" => 5 }
  },
  {
    name: "Coffee", scent_family: :gourmand, note_type: :middle,
    description: "Rich, roasted, slightly bitter",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "Rich, roasted, and complex with a distinctive bitter-sweet quality. The CO2 extract captures both the bright, fruity top notes and the deep, smoky-roasted base. Has a stimulating, addictive quality in compositions.",
    characteristics: "roasted, bitter, complex, stimulating, rich, smoky, addictive",
    synonyms: "Cafe, Kaffee",
    origin: "Coffea arabica/robusta, Ethiopia, Colombia, Brazil",
    extraction_method: "CO2 extraction of roasted beans",
    blending_tip: "A powerful gourmand accent that adds instant sophistication. Pairs with vanilla, whiskey, tobacco, and leather accords. CO2 extract is far superior to fragrance oils. Use sparingly — it can easily dominate. Try with oud for an unusual but compelling combination.",
    abc_profile: { "gourmand" => 60, "spicy" => 15, "woody" => 15, "oriental" => 10 }
  },
  {
    name: "Honey", scent_family: :gourmand, note_type: :middle,
    description: "Sweet, warm, slightly waxy",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "Sweet, warm, and distinctly waxy with an animalic, slightly phenolic quality. Natural honey absolute has a dark, almost fecal-indolic depth that is far more complex than its sweet reputation suggests. The beeswax facet adds a unique warmth.",
    characteristics: "sweet, waxy, animalic, dark, warm, phenolic, beeswax",
    synonyms: "Miel",
    origin: "Apis mellifera (bees), various origins; absolute from honeycomb",
    extraction_method: "Solvent extraction (absolute) from honeycomb or beeswax",
    blending_tip: "Far more complex than simple sweetness — the animalic facet makes honey absolute an unusual material. Pairs with tobacco, leather, and hay accords. Use with phenylacetic acid to enhance the honeyed, animalic quality. Works in Oriental and chypre compositions.",
    abc_profile: { "gourmand" => 50, "musk" => 20, "oriental" => 15, "floral" => 15 }
  },
  {
    name: "Caramel", scent_family: :gourmand, note_type: :base,
    description: "Sweet, buttery, warm",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "Sweet, buttery, and distinctly burnt-sugar quality. The molecular basis includes ethyl maltol, furaneol, and related molecules. Has a comforting, nostalgic quality that evokes childhood treats and warmth.",
    characteristics: "sweet, buttery, burnt-sugar, comforting, nostalgic, warm",
    synonyms: "Toffee, Butterscotch",
    origin: "Synthetic (ethyl maltol, furaneol, caramel furanone)",
    extraction_method: "Synthetic production",
    blending_tip: "A key gourmand building block. Use ethyl maltol for a generic sweetness, furaneol for more specific caramel character. Pairs with vanilla, tonka bean, and dried-fruit notes. Can be overpowering — use restraint for sophistication.",
    abc_profile: { "gourmand" => 80, "oriental" => 10, "amber" => 10 }
  },

  # ============= AQUATIC - TOP/MIDDLE NOTES =============
  {
    name: "Sea Salt", scent_family: :aquatic, note_type: :top,
    description: "Fresh, mineral, oceanic",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Fresh, mineral, and distinctly oceanic with a clean, briny quality. Achieved through specific molecules like Calone and marine accords. Has a cool, wind-swept quality that evokes coastal landscapes.",
    characteristics: "mineral, briny, oceanic, clean, coastal, wind-swept, cool",
    synonyms: "Marine, Sea Breeze, Sel Marin",
    origin: "Synthetic (Calone, marine accords)",
    extraction_method: "Synthetic production (Calone, Algone, Maritima)",
    blending_tip: "Creates instant aquatic, oceanic effects. Calone is the classic marine molecule but can smell dated — modern marine accords are more sophisticated. Pairs with citrus and green notes for fresh aquatic compositions. Use sparingly to avoid a 'synthetic sea' effect.",
    abc_profile: { "aquatic" => 70, "fresh" => 20, "green" => 10 }
  },
  {
    name: "Seaweed", scent_family: :aquatic, note_type: :middle,
    description: "Marine, fresh, slightly green",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A distinctive marine-green note with a slightly saline, iodic quality. Provides a more natural and complex marine character than pure synthetic marine notes. Has an earthy, organic depth.",
    characteristics: "marine, green, saline, iodic, organic, natural-marine",
    synonyms: "Algue, Kelp",
    origin: "Various marine algae; also reconstructed synthetically",
    extraction_method: "CO2 extraction or synthetic reconstruction",
    blending_tip: "Adds a natural marine character that is more complex than Calone alone. Pairs with driftwood, salt, and citrus for realistic ocean compositions. Use with mineral accords for a beach-inspired effect.",
    abc_profile: { "aquatic" => 55, "green" => 25, "woody" => 10, "fresh" => 10 }
  },
  {
    name: "Water Lily", scent_family: :aquatic, note_type: :middle,
    description: "Fresh, clean, aquatic floral",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :soft,
    olfactive_profile: "A delicate, watery-floral note with a clean, transparent quality. Has a dewy freshness that suggests water and flowers simultaneously. One of the lightest and most ephemeral floral notes.",
    characteristics: "watery, floral, transparent, dewy, clean, ephemeral, delicate",
    synonyms: "Lotus, Nymphaea",
    origin: "Nymphaea species; reconstructed synthetically",
    extraction_method: "Headspace/synthetic reconstruction",
    blending_tip: "Adds a watery-floral transparency. Pairs with other aquatic notes and light florals for minimalist, clean compositions. Works well with green tea and white musks for sheer, skin-scent effects.",
    abc_profile: { "aquatic" => 40, "floral" => 35, "fresh" => 15, "green" => 10 }
  },

  # ============= CHYPRE - MIDDLE/BASE NOTES =============
  {
    name: "Oakmoss", scent_family: :chypre, note_type: :base, cas_number: "9000-50-4",
    description: "Earthy, mossy, slightly sweet",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "Earthy, damp-forest mossy with a slightly sweet, marine-like quality. The absolute is dark green and richly complex with phenolic, leather-like nuances. Heavily restricted by IFRA but irreplaceable in classic chypre compositions.",
    characteristics: "earthy, mossy, damp-forest, phenolic, leathery, green, classic",
    synonyms: "Mousse de Chene, Evernia Prunastri",
    origin: "Evernia prunastri lichen, collected from oak trees, Balkans, France",
    extraction_method: "Solvent extraction (absolute) from dried lichen",
    blending_tip: "The defining ingredient of the chypre family. Now heavily IFRA-restricted (atranol content). Pairs classically with bergamot (top) and labdanum (base) in the chypre triad. Modern substitutes include Evernyl and Orcanox. Even small amounts add incredible depth.",
    abc_profile: { "chypre" => 60, "woody" => 20, "green" => 10, "amber" => 10 }
  },
  {
    name: "Treemoss", scent_family: :chypre, note_type: :base, cas_number: "90028-67-4",
    description: "Earthy, woody, damp forest",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "Similar to oakmoss but with a more woody, less marine character. Has a distinctive damp-forest, bark-like quality with green, slightly turpentine-like nuances. Often used alongside oakmoss to build complexity.",
    characteristics: "earthy, woody, bark-like, damp-forest, turpentine, green",
    synonyms: "Mousse d'Arbre, Evernia Furfuracea",
    origin: "Evernia furfuracea lichen, collected from conifer trees, Balkans",
    extraction_method: "Solvent extraction (absolute) from dried lichen",
    blending_tip: "Provides similar mossy character to oakmoss with a more woody quality. Same IFRA restrictions apply. Use atranol-free versions for compliance. Pairs with oakmoss for classic chypre depth, or with cedarwood for a woody-mossy effect.",
    abc_profile: { "chypre" => 50, "woody" => 30, "green" => 15, "amber" => 5 }
  },

  # ============= FOUGERE =============
  {
    name: "Coumarin", scent_family: :fougere, note_type: :middle, cas_number: "91-64-5",
    description: "Hay-like, warm, slightly vanilla, tonka",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "Sweet, warm, and distinctly hay-like with a vanilla-tonka quality. The defining molecule of the fougere family (along with lavender and oakmoss). Has a warm, powdery sweetness that is both comforting and sophisticated.",
    characteristics: "hay-like, sweet, warm, powdery, tonka, vanilla-like, fougere",
    synonyms: "Coumarine, Cumarin",
    origin: "Synthetic (naturally found in tonka bean, sweet clover, cassia)",
    extraction_method: "Synthetic production",
    blending_tip: "One of the three pillars of fougere (with lavender and oakmoss). Bridges floral and woody-ambery notes. Pairs with lavender for the classic fougere accord. Essential in masculine fragrances. Works with vanilla for a natural tonka bean effect.",
    abc_profile: { "fougere" => 55, "oriental" => 20, "gourmand" => 15, "amber" => 10 }
  },
]

SCENT_NOTE_PAIRINGS_DATA = [
  # Classic pairings
  { note1: "Rose", note2: "Jasmine", harmony_type: :complementary, notes: "The 'marriage of perfumery' — the most classic floral combination" },
  { note1: "Rose", note2: "Sandalwood", harmony_type: :complementary, notes: "Iconic East-meets-West combination; warm, creamy floral" },
  { note1: "Rose", note2: "Oud", harmony_type: :complementary, notes: "Cornerstone of Middle Eastern perfumery; opulent and complex" },
  { note1: "Rose", note2: "Patchouli", harmony_type: :enhancing, notes: "Foundation of the chypre family; earthy-floral depth" },
  { note1: "Rose", note2: "Saffron", harmony_type: :enhancing, notes: "Luxurious Middle Eastern pairing; metallic-floral richness" },

  # Citrus pairings
  { note1: "Bergamot", note2: "Neroli", harmony_type: :complementary, notes: "Classic eau de cologne foundation; bright citrus-floral" },
  { note1: "Bergamot", note2: "Vetiver", harmony_type: :contrasting, notes: "Fresh top meets earthy base; sophisticated and modern" },
  { note1: "Bergamot", note2: "Oakmoss", harmony_type: :bridging, notes: "Top and base of the classic chypre triad" },
  { note1: "Grapefruit", note2: "Vetiver", harmony_type: :contrasting, notes: "Guerlain Vetiver-style; tart freshness on earthy roots" },
  { note1: "Grapefruit", note2: "Black Pepper", harmony_type: :enhancing, notes: "Modern masculine freshness; sporty and sophisticated" },
  { note1: "Lime", note2: "Ginger", harmony_type: :complementary, notes: "Sparkling citrus-spice; cocktail-inspired freshness" },
  { note1: "Orange", note2: "Cinnamon", harmony_type: :complementary, notes: "Classic Oriental opening; warm and comforting" },
  { note1: "Mandarin", note2: "Ylang Ylang", harmony_type: :bridging, notes: "Sweet citrus to exotic floral; seamless transition" },

  # Jasmine pairings
  { note1: "Jasmine", note2: "Sandalwood", harmony_type: :complementary, notes: "Rich, sensual warmth; classic Indian combination" },
  { note1: "Jasmine", note2: "Tuberose", harmony_type: :enhancing, notes: "White floral powerhouse; opulent and narcotic" },

  # Wood pairings
  { note1: "Sandalwood", note2: "Vanilla", harmony_type: :complementary, notes: "Creamy, enveloping warmth; universally appealing" },
  { note1: "Cedarwood", note2: "Vetiver", harmony_type: :complementary, notes: "Woody backbone; dry and sophisticated" },
  { note1: "Cedarwood", note2: "Iris", harmony_type: :enhancing, notes: "Powdery-woody refinement; luxury signature" },
  { note1: "Oud", note2: "Saffron", harmony_type: :complementary, notes: "Arabian perfumery classic; rich and precious" },
  { note1: "Patchouli", note2: "Vanilla", harmony_type: :bridging, notes: "Earthy sweetness; foundation of many Orientals" },

  # Spice pairings
  { note1: "Cardamom", note2: "Rose", harmony_type: :complementary, notes: "Elegant spice-floral; Middle Eastern refinement" },
  { note1: "Cinnamon", note2: "Vanilla", harmony_type: :complementary, notes: "Warm gourmand classic; baked-goods comfort" },
  { note1: "Black Pepper", note2: "Iris", harmony_type: :contrasting, notes: "Modern contrast of sharp spice and powdery elegance" },
  { note1: "Pink Pepper", note2: "Rose", harmony_type: :enhancing, notes: "Rosy-spicy feminine sparkle; modern classic" },
  { note1: "Nutmeg", note2: "Vanilla", harmony_type: :complementary, notes: "Sweet spice-gourmand warmth; holiday comfort" },

  # Oriental pairings
  { note1: "Frankincense", note2: "Myrrh", harmony_type: :complementary, notes: "Sacred incense duo; meditative and ancient" },
  { note1: "Benzoin", note2: "Labdanum", harmony_type: :complementary, notes: "Foundation of amber accords; warm and resinous" },
  { note1: "Tonka Bean", note2: "Lavender", harmony_type: :bridging, notes: "Classic fougere bridge; hay-like warmth meets aromatic freshness" },
  { note1: "Frankincense", note2: "Sandalwood", harmony_type: :complementary, notes: "Spiritual woody accord; silvery warmth" },

  # Green/Fresh pairings
  { note1: "Galbanum", note2: "Iris", harmony_type: :contrasting, notes: "Sharp green meets powdery elegance; Chanel No. 19 style" },
  { note1: "Green Tea", note2: "Yuzu", harmony_type: :complementary, notes: "Japanese-inspired freshness; zen simplicity" },
  { note1: "Lavender", note2: "Coumarin", harmony_type: :complementary, notes: "Fougere foundation; aromatic-sweet classic" },
  { note1: "Lavender", note2: "Geranium", harmony_type: :complementary, notes: "Time-tested aromatic combination; fresh herbal-floral" },
  { note1: "Petitgrain", note2: "Neroli", harmony_type: :complementary, notes: "Same plant, different parts; complete orange tree accord" },

  # Musk/Aquatic pairings
  { note1: "White Musk", note2: "Iris", harmony_type: :enhancing, notes: "Powdery skin-scent; intimate and refined" },
  { note1: "Ambrette Seed", note2: "Rose", harmony_type: :enhancing, notes: "Natural musk-floral; luxurious skin-like warmth" },
  { note1: "Sea Salt", note2: "Lime", harmony_type: :complementary, notes: "Coastal freshness; margarita-inspired" },
  { note1: "Water Lily", note2: "White Musk", harmony_type: :complementary, notes: "Sheer aquatic-floral; clean skin scent" },

  # Gourmand pairings
  { note1: "Cocoa", note2: "Vanilla", harmony_type: :complementary, notes: "Chocolate gourmand classic; indulgent warmth" },
  { note1: "Coffee", note2: "Oud", harmony_type: :contrasting, notes: "Unexpected luxury; roasted depth meets precious wood" },
  { note1: "Coffee", note2: "Vanilla", harmony_type: :complementary, notes: "Latte-inspired; creamy roasted sweetness" },
  { note1: "Honey", note2: "Labdanum", harmony_type: :enhancing, notes: "Animalic sweetness; amber-honey depth" },
  { note1: "Caramel", note2: "Tonka Bean", harmony_type: :complementary, notes: "Sweet gourmand base; toffee-like warmth" },

  # Cross-family bridges
  { note1: "Violet", note2: "Iris", harmony_type: :complementary, notes: "Powdery floral duo; refined elegance" },
  { note1: "Ylang Ylang", note2: "Vetiver", harmony_type: :contrasting, notes: "Exotic sweetness on earthy roots; tropical depth" },
  { note1: "Osmanthus", note2: "Oud", harmony_type: :bridging, notes: "Fruity-leather meets precious wood; East Asian luxury" },
  { note1: "Magnolia", note2: "Lemon", harmony_type: :enhancing, notes: "Sparkling citrus-floral; champagne-like brightness" },
  { note1: "Birch", note2: "Labdanum", harmony_type: :complementary, notes: "Russian leather accord; smoky, animalic depth" },
  { note1: "Pine", note2: "Eucalyptus", harmony_type: :complementary, notes: "Forest accord; fresh coniferous depth" },
  { note1: "Basil", note2: "Bergamot", harmony_type: :complementary, notes: "Mediterranean freshness; herbal-citrus brightness" },
  { note1: "Oakmoss", note2: "Labdanum", harmony_type: :complementary, notes: "Chypre foundation; mossy-amber depth" },
  { note1: "Geranium", note2: "Mint", harmony_type: :bridging, notes: "Aromatic freshness; rosy-cool complexity" },
]
