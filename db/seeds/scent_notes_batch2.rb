SCENT_NOTES_BATCH2 = [
  # ============= KEY AROMA CHEMICALS (Firmenich / IFF / Givaudan palette) =============
  {
    name: "Hedione", scent_family: :fresh, note_type: :middle,
    description: "Transparent, jasmine-like, radiant diffuser",
    volatility: :medium_volatility, longevity: :long_longevity, intensity: :soft,
    olfactive_profile: "The most widely used aroma chemical in modern perfumery. A transparent, jasmine-like note with extraordinary radiance and diffusion. Not really a jasmine — more like a clean, airy, green-floral freshness that lifts everything around it.",
    characteristics: "transparent, jasmine-like, radiant, airy, clean, diffusive, green-floral",
    synonyms: "Methyl dihydrojasmonate, Paradisone (HC version)",
    origin: "Synthetic — Firmenich (discovered 1962, first used in Eau Sauvage by Dior)",
    extraction_method: "Synthetic molecule (methyl dihydrojasmonate)",
    blending_tip: "Used in nearly every modern fragrance at 5-30%. Creates transparency and radiance. Hedione HC (high-cis) is more powerful. Pairs with everything — the ultimate blender and diffuser. Activates human pheromone receptors.",
    abc_profile: { "fresh" => 40, "floral" => 35, "green" => 15, "musk" => 10 }
  },
  {
    name: "Cashmeran", scent_family: :woody, note_type: :base,
    description: "Warm, musky, spicy-woody cashmere softness",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "A unique synthetic with a warm, musky-spicy-woody character that evokes the softness of cashmere fabric. Has a slightly fruity, ambery warmth with excellent tenacity. One of the most important bases in modern perfumery.",
    characteristics: "warm, musky, spicy-woody, cashmere, soft, ambery, fruity-warm",
    synonyms: "Cashmeran, DPMI, Veloutone",
    origin: "Synthetic — IFF (6,7-dihydro-1,1,2,3,3-pentamethyl-4(5H)-indanone)",
    extraction_method: "Synthetic molecule",
    blending_tip: "Adds warmth and softness without weight. At low doses creates a cozy, textile-like warmth. Pairs with musks, amber, and woods. Essential in cashmere-wood and cozy-warm compositions. Works in both masculine and feminine.",
    abc_profile: { "woody" => 35, "musk" => 25, "amber" => 20, "spicy" => 20 }
  },
  {
    name: "Clearwood", scent_family: :woody, note_type: :base,
    description: "Biotech patchouli-like, clean, sustainable wood",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "A Firmenich biotech ingredient that provides a clean, refined patchouli-woody character without the earthy heaviness of natural patchouli. Has a transparent, almost crystalline woody quality with subtle amber facets.",
    characteristics: "clean, patchouli-like, transparent, crystalline, woody, sustainable, modern",
    synonyms: "Clearwood by Firmenich",
    origin: "Synthetic — Firmenich (produced via white biotechnology/fermentation)",
    extraction_method: "Biosynthesis (fermentation of sugarcane)",
    blending_tip: "A sustainable alternative to patchouli with a cleaner, more transparent character. Works in modern woody-amber bases. Pairs with Ambroxan and musks for a clean, contemporary base. Excellent for sustainability-focused formulations.",
    abc_profile: { "woody" => 50, "amber" => 20, "musk" => 20, "chypre" => 10 }
  },
  {
    name: "Ambroxan", scent_family: :amber, note_type: :base,
    description: "Warm, salty, skin-like amber-musk radiance",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "The synthetic heart of ambergris — warm, slightly salty, and skin-like with a distinctive radiance. Creates an aura-like projection that smells different to each person. The key molecule behind Molecule 02 and many niche bestsellers.",
    characteristics: "warm, salty, skin-like, radiant, aura-like, amber, personal",
    synonyms: "Ambroxide, Cetalox, Ambrofix, Molecule 02",
    origin: "Synthetic — originally derived from sclareol (clary sage), now manufactured at scale",
    extraction_method: "Hemisynthesis from sclareol or total synthesis",
    blending_tip: "The modern perfumer's essential tool. At high concentrations creates 'your skin but better.' At lower doses adds warmth and radiance. Pairs with Iso E Super for the modern mineral-musk base. Works with everything.",
    abc_profile: { "amber" => 40, "musk" => 30, "woody" => 15, "aquatic" => 15 }
  },
  {
    name: "Galaxolide", scent_family: :musk, note_type: :base,
    description: "Clean, sweet, laundry-fresh polycyclic musk",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "The most widely used musk in the world — the clean, sweet scent that defines 'fresh laundry.' A polycyclic musk with a warm, slightly metallic sweetness. Universally recognized and associated with cleanliness.",
    characteristics: "clean, sweet, laundry-fresh, metallic, warm, universal, modern",
    synonyms: "HHCB, Abbalide",
    origin: "Synthetic — IFF/Givaudan",
    extraction_method: "Synthetic polycyclic musk molecule",
    blending_tip: "The workhorse of functional perfumery (laundry, soap). In fine fragrance, use at moderate levels for a clean base. Pairs with aldehydes and white florals. Some people are anosmic to it. Macrocyclic musks are considered more refined.",
    abc_profile: { "musk" => 60, "fresh" => 20, "floral" => 10, "amber" => 10 }
  },
  {
    name: "Muscone", scent_family: :musk, note_type: :base,
    description: "Powdery, animalic, noble natural musk",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :strong,
    olfactive_profile: "The actual molecule found in natural musk deer secretion, now produced synthetically. A noble, powdery musk with a warm, subtly animalic character. Richer and more complex than polycyclic musks. Has an extraordinary tenacity.",
    characteristics: "powdery, animalic, noble, warm, complex, tenacious, intimate",
    synonyms: "Muscenone, 3-Methylcyclopentadecanone",
    origin: "Synthetic macrocyclic musk (originally from Moschus moschiferus)",
    extraction_method: "Synthetic (macrocyclic ketone)",
    blending_tip: "The finest type of musk — powdery, warm, and noble. More expensive than polycyclic musks but far superior in quality. Pairs with rose, sandalwood, and amber. Use as a luxurious base note for fine fragrance.",
    abc_profile: { "musk" => 55, "amber" => 20, "oriental" => 15, "floral" => 10 }
  },
  {
    name: "Calone", scent_family: :aquatic, note_type: :top,
    description: "Watermelon-marine, ozonic, aquatic molecule",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :strong,
    olfactive_profile: "The molecule that invented the aquatic fragrance category. Has a distinctive watermelon-marine character that is immediately recognizable. At low doses, creates a fresh, ozonic effect; at higher doses, becomes distinctly watermelon-like.",
    characteristics: "watermelon, marine, ozonic, fresh, modern, transparent, clean",
    synonyms: "Methylbenzodioxepinone, Watermelon Ketone",
    origin: "Synthetic — Pfizer (discovered 1966), popularized by New West (1988) and L'Eau d'Issey (1992)",
    extraction_method: "Synthetic molecule",
    blending_tip: "The defining molecule of aquatic perfumery. Use very sparingly — it dominates quickly. Best at 0.1-1% of the formula. Pairs with Hedione and transparent florals. Creates the marine-ozonic freshness of 1990s fragrances.",
    abc_profile: { "aquatic" => 55, "fresh" => 25, "green" => 10, "floral" => 10 }
  },
  {
    name: "Linalool", scent_family: :fresh, note_type: :top, cas_number: "78-70-6",
    description: "Fresh, floral-woody, clean universal terpene",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "One of the most important molecules in perfumery and the main component of lavender, coriander, and rosewood. Has a clean, fresh, slightly floral-woody character. Found in over 200 plants. The backbone of countless fragrances.",
    characteristics: "fresh, floral-woody, clean, light, versatile, natural, universal",
    synonyms: "Linalol, Licareol",
    origin: "Found in lavender, coriander, rosewood, and 200+ plants; also synthetic",
    extraction_method: "Isolation from essential oils or synthetic",
    blending_tip: "The universal fresh-floral note. Use to add a clean, natural freshness. Bridges herbal, floral, and citrus accords. Exists in two enantiomers: (R)-linalool (lavender-like) and (S)-linalool (coriander-like).",
    abc_profile: { "fresh" => 35, "floral" => 30, "green" => 20, "woody" => 15 }
  },
  {
    name: "Aldehyde C-9", scent_family: :fresh, note_type: :top,
    description: "Rose-like, waxy, slightly fatty floral aldehydic note",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Nonanal (C-9) has a distinctive rose-like, waxy quality with green-fatty undertones. Less soapy than higher aldehydes. Adds a natural, slightly oily floral lift. Used to enhance rose and citrus compositions.",
    characteristics: "rose-like, waxy, fatty, floral, oily, green",
    synonyms: "Nonanal, Pelargonaldehyde, Aldehyde C-9",
    origin: "Synthetic (CAS 124-19-6)",
    extraction_method: "Synthetic (oxidation of nonanol)",
    blending_tip: "Enhances rose accords naturally. Blends well with citrus and geranium. Use at 0.5–2% to add a waxy, rosy lift without becoming soapy.",
    abc_profile: { "floral" => 40, "fresh" => 30, "citrus" => 20, "green" => 10 }
  },
  {
    name: "Aldehyde C-10", scent_family: :fresh, note_type: :top,
    description: "Orange peel, waxy, slightly fatty citrus aldehydic note",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Decanal (C-10) has a bright, orange-peel character with a distinctive waxy-fatty quality. More citrus-oriented than other fatty aldehydes. Provides a natural orange rind freshness that complements citrus and floral bouquets.",
    characteristics: "orange peel, waxy, fatty, citrus, bright, clean",
    synonyms: "Decanal, Capric Aldehyde, Aldehyde C-10",
    origin: "Synthetic (CAS 112-31-2)",
    extraction_method: "Synthetic (oxidation of decanol)",
    blending_tip: "Excellent in citrus and neroli accords. Pairs with orange blossom and petitgrain. Use at 0.5–3% for a natural orange rind effect.",
    abc_profile: { "citrus" => 45, "fresh" => 30, "floral" => 15, "green" => 10 }
  },
  {
    name: "Aldehyde C-11", scent_family: :fresh, note_type: :top,
    description: "Clean, metallic, sparkling waxy aldehydic note",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :strong,
    olfactive_profile: "Undecanal (C-11) is the quintessential 'aldehydic' note — clean, metallic, and sparkling with a distinctive soapy-waxy character. The backbone of the Chanel No. 5 accord. Provides a luxurious, champagne-like effervescence that lifts floral compositions.",
    characteristics: "metallic, sparkling, clean, soapy, waxy, champagne-like, luxurious",
    synonyms: "Undecanal, Undecylenic Aldehyde, Aldehyde C-11",
    origin: "Synthetic (CAS 112-44-7)",
    extraction_method: "Synthetic (oxidation of undecanol)",
    blending_tip: "The defining aldehydic sparkle. Essential for Chanel No. 5-style compositions. Use at 1–5% with rose and jasmine for classic French perfumery grandeur.",
    abc_profile: { "fresh" => 40, "floral" => 25, "musk" => 20, "citrus" => 15 }
  },
  {
    name: "Aldehyde C-12", scent_family: :fresh, note_type: :top,
    description: "Soapy, warm, powdery waxy aldehydic note",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :strong,
    olfactive_profile: "Lauric aldehyde (C-12) is the warmest and soapiest of the fatty aldehydes. Distinctly powdery-soapy with a warm, almost floral-waxy character. Provides body and warmth to aldehydic accords. The 'comfort' aldehyde that rounds out harsher metallic notes.",
    characteristics: "soapy, warm, powdery, waxy, floral, comforting, luxurious",
    synonyms: "Dodecanal, Lauric Aldehyde, Aldehyde C-12 Lauric",
    origin: "Synthetic (CAS 112-54-9)",
    extraction_method: "Synthetic (oxidation of lauryl alcohol)",
    blending_tip: "Adds warmth and soapiness to aldehydic accords. Pair with C-11 for the classic No. 5 effect. Also works in powdery musks and iris compositions. Use at 1–4%.",
    abc_profile: { "fresh" => 30, "floral" => 25, "musk" => 25, "oriental" => 20 }
  },

  # ============= MORE FLORALS =============
  {
    name: "Lily", scent_family: :floral, note_type: :middle,
    description: "Regal, heady, intensely sweet white floral",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "A grand, regal white floral (distinct from lily of the valley). Oriental lilies like Stargazer have an intensely sweet, almost cloying headiness with spicy, cinnamon-like facets. Powerful and dramatic — a statement floral.",
    characteristics: "regal, heady, sweet, spicy, cinnamon-like, dramatic, opulent",
    synonyms: "Lilium, Lys, Giglio, Stargazer Lily",
    origin: "Lilium spp., synthetic reconstruction (hydroxycitronellal-based)",
    extraction_method: "Primarily synthetic reconstruction (natural extraction is impractical)",
    blending_tip: "Build with hydroxycitronellal, cyclopidene, and eugenol for the spicy-sweet character. Distinct from lily of the valley (muguet). Pairs with tuberose and jasmine for an opulent white floral bouquet.",
    abc_profile: { "floral" => 65, "spicy" => 15, "green" => 10, "oriental" => 10 }
  },
  {
    name: "Narcissus", scent_family: :floral, note_type: :middle, cas_number: "68917-12-4",
    description: "Green, earthy, slightly narcotic spring flower",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "A complex floral with a distinctive green, earthy, almost hyacinth-like quality. The absolute has a darker, more narcotic character with hay-like and slightly animalic facets. One of the most interesting and complex floral absolutes.",
    characteristics: "green, earthy, narcotic, hay-like, animalic, complex, dark-floral",
    synonyms: "Narcisse, Daffodil, Jonquil",
    origin: "Narcissus poeticus / N. jonquilla, Auvergne (France), Netherlands",
    extraction_method: "Solvent extraction (absolute) — very expensive",
    blending_tip: "One of the most expensive absolutes in perfumery. The green-narcotic character is unique. Pairs with green notes, moss, and hay. Use in sophisticated green-floral compositions. A few drops transform a formula.",
    abc_profile: { "floral" => 45, "green" => 30, "musk" => 15, "oriental" => 10 }
  },
  {
    name: "Hyacinth", scent_family: :floral, note_type: :middle,
    description: "Intensely green, dewy, sharp spring bulb flower",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "One of the greenest florals — intensely fresh, dewy, and sharp with a piercing green character. Has a crisp, almost metallic freshness combined with a sweet, honey-like depth. Evokes spring gardens and damp morning earth.",
    characteristics: "green, dewy, sharp, piercing, metallic, honey-tinged, springtime",
    synonyms: "Jacinthe, Giacinto",
    origin: "Hyacinthus orientalis, Netherlands, synthetic reconstruction",
    extraction_method: "Primarily synthetic reconstruction (phenylacetaldehyde-based)",
    blending_tip: "One of the most important green-floral notes. Build with phenylacetaldehyde, galbanum, and green notes. Pairs with narcissus, green tea, and fresh woods. Creates a distinctive early-spring garden atmosphere.",
    abc_profile: { "floral" => 45, "green" => 35, "fresh" => 10, "aquatic" => 10 }
  },
  {
    name: "Tiare", scent_family: :floral, note_type: :middle,
    description: "Creamy, coconut-sweet, tropical Tahitian flower",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "The iconic flower of Tahiti and French Polynesia — a gardenia relative with a distinctive creamy, coconut-like sweetness. The traditional monoi oil (tiare macerated in coconut oil) defines the Polynesian beauty aesthetic.",
    characteristics: "creamy, coconut-sweet, tropical, Tahitian, exotic, sensual, beach-like",
    synonyms: "Tiare Tahiti, Gardenia taitensis",
    origin: "Gardenia taitensis, Tahiti, French Polynesia",
    extraction_method: "Enfleurage in coconut oil (traditional monoi) or synthetic",
    blending_tip: "Essential for tropical and beach-inspired compositions. Build with gardenia, coconut, and vanilla. The monoi tradition (tiare in coconut oil) is one of the oldest perfumery practices. Pairs with ylang ylang and sandalwood.",
    abc_profile: { "floral" => 50, "gourmand" => 25, "oriental" => 15, "green" => 10 }
  },
  {
    name: "Tuberose Absolute", scent_family: :floral, note_type: :middle, cas_number: "8024-05-3",
    description: "Ultra-opulent, buttery, narcotic night-blooming",
    volatility: :medium_volatility, longevity: :very_long_longevity, intensity: :powerful,
    olfactive_profile: "The most opulent material in natural perfumery. The absolute is far richer and more complex than synthetic tuberose — a creamy, buttery, narcotic-sweet floral with a slightly rubbery, mushroom-like undertone that makes it incredibly addictive.",
    characteristics: "ultra-opulent, buttery, narcotic, creamy, rubbery, addictive, nocturnal",
    synonyms: "Rajnigandha, Polianthes Tuberosa Absolute",
    origin: "Polianthes tuberosa, India (major producer), Grasse",
    extraction_method: "Solvent extraction (absolute) — one of the most expensive florals",
    blending_tip: "One of the most powerful and expensive natural materials. A tiny amount transforms a composition. Pairs with gardenia, coconut, and sandalwood. The butter-cream character works in gourmand-florals.",
    abc_profile: { "floral" => 60, "gourmand" => 20, "oriental" => 10, "green" => 10 }
  },
  {
    name: "Poppy", scent_family: :floral, note_type: :middle,
    description: "Delicate, papery, slightly earthy red floral",
    volatility: :medium_volatility, longevity: :short_longevity, intensity: :soft,
    olfactive_profile: "A delicate, almost scentless flower in nature. In perfumery, poppy is a fantasy note with a papery, slightly earthy quality and faint sweet-green facets. Evokes red fields in Provence and nostalgic summer landscapes.",
    characteristics: "delicate, papery, earthy, faint, nostalgic, red, dreamy",
    synonyms: "Coquelicot, Papaver, Pavot",
    origin: "Papaver rhoeas, fantasy reconstruction",
    extraction_method: "Synthetic reconstruction (fantasy note)",
    blending_tip: "A romantic fantasy note. Build with light musks, a touch of iris, and red fruit accords. Pairs with peony, rose, and light woods. Creates a nostalgic, impressionistic floral character.",
    abc_profile: { "floral" => 50, "green" => 20, "musk" => 15, "fresh" => 15 }
  },

  # ============= MORE CITRUS =============
  {
    name: "Tangerine", scent_family: :citrus, note_type: :top, cas_number: "8016-85-1",
    description: "Bright, sweet, candy-like citrus variation",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Similar to mandarin but sweeter and more candy-like. American tangerine oil has a brighter, less complex character than Italian mandarin. The sweetness makes it particularly appealing in gourmand-citrus combinations.",
    characteristics: "bright, sweet, candy-like, cheerful, simple, juicy, approachable",
    synonyms: "Tangarine, Dancy Tangerine",
    origin: "Citrus reticulata / C. tangerina, Florida, Brazil",
    extraction_method: "Cold pressing of fruit rind",
    blending_tip: "Brighter and sweeter than mandarin. Works well in youthful, cheerful compositions. Pairs with vanilla and gourmand notes for candy-citrus effects. Less sophisticated than mandarin but more immediately appealing.",
    abc_profile: { "citrus" => 70, "gourmand" => 15, "fresh" => 10, "floral" => 5 }
  },
  {
    name: "Clementine", scent_family: :citrus, note_type: :top,
    description: "Sweet, seedless, delicate winter citrus",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :soft,
    olfactive_profile: "The sweetest and most delicate of the mandarin family. Has a gentle, honeyed citrus quality with minimal bitterness. Evokes Christmas stockings and winter markets. Less aggressive than orange, more refined than tangerine.",
    characteristics: "sweet, delicate, honeyed, gentle, winter, refined, seedless",
    synonyms: "Clémentine, Citrus clementina",
    origin: "Citrus clementina, Corsica, Spain, Morocco",
    extraction_method: "Cold pressing of fruit rind",
    blending_tip: "The gentlest citrus — perfect for delicate, soft compositions. Works in winter-themed fragrances with spice and wood. Pairs with cinnamon, clove, and vanilla for a holiday feel.",
    abc_profile: { "citrus" => 70, "gourmand" => 15, "floral" => 10, "fresh" => 5 }
  },

  # ============= MORE WOODS =============
  {
    name: "Mahogany", scent_family: :woody, note_type: :base,
    description: "Rich, warm, reddish tropical luxury hardwood",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A rich, warm wood with a slightly sweet, almost balsamic character. Evokes antique furniture, gentlemen's studies, and colonial luxury. Darker and warmer than cedar, lighter and more refined than ebony.",
    characteristics: "rich, warm, reddish, balsamic, colonial, luxurious, antique",
    synonyms: "Acajou, Mogano, Swietenia",
    origin: "Fantasy reconstruction (Swietenia mahagoni, synthetic accord)",
    extraction_method: "Synthetic reconstruction",
    blending_tip: "Build with cedarwood, sandalwood, and a touch of balsamic notes. Adds a rich, furniture-like warmth. Pairs with leather, tobacco, and cognac accords. Excellent in classic masculine compositions.",
    abc_profile: { "woody" => 55, "amber" => 20, "oriental" => 15, "spicy" => 10 }
  },
  {
    name: "Gaiac", scent_family: :woody, note_type: :base, cas_number: "8016-23-7",
    description: "Smoky, creamy, rosy-tea precious wood",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A distinctive wood with a smoky, slightly rosy, tea-like character. Has a creamy smoothness that bridges woody and floral families. The blue oil turns solid at room temperature. One of the most characterful woods in the palette.",
    characteristics: "smoky, creamy, rosy, tea-like, blue-green, smooth, distinctive",
    synonyms: "Guaiacwood, Bois de Gaiac, Bulnesia sarmientoi",
    origin: "Bulnesia sarmientoi, Paraguay, Argentina (CITES regulated)",
    extraction_method: "Steam distillation of wood",
    blending_tip: "The smoky-rosy character is unique. Pairs beautifully with rose, tea, and leather. Works in smoky-floral accords. Use guaiol (isolated from guaiacwood) for a creamier, more focused effect.",
    abc_profile: { "woody" => 45, "floral" => 20, "oriental" => 20, "musk" => 15 }
  },
  {
    name: "Driftwood Accord", scent_family: :woody, note_type: :base,
    description: "Sun-bleached, salty, mineral coastal timber",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "Different from the aquatic Driftwood — this is the pure wood aspect. Sun-bleached, stripped of bark, mineral and salty from ocean exposure. A dry, skeletal wood with a unique coastal character, almost fossilized.",
    characteristics: "sun-bleached, salty, mineral, dry, skeletal, coastal, stripped",
    synonyms: "Bois Flotté, Weathered Wood",
    origin: "Synthetic reconstruction",
    extraction_method: "Synthetic accord",
    blending_tip: "Use Cashmeran, Iso E Super, and a salt molecule for the base. Add a marine top note for the coastal effect. Pairs with ambergris, sea salt, and clean musks. Perfect for coastal and Mediterranean fragrances.",
    abc_profile: { "woody" => 45, "aquatic" => 25, "musk" => 15, "fresh" => 15 }
  },
  {
    name: "Bamboo Wood", scent_family: :woody, note_type: :middle,
    description: "Clean, green-woody, lightweight Asian timber",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :soft,
    olfactive_profile: "Different from green Bamboo — this captures the actual dried bamboo wood/cane character. A clean, lightweight wood with green tea-like facets and a subtle sweetness. Elegant and minimal.",
    characteristics: "clean, lightweight, green-woody, minimal, elegant, Asian, subtle",
    synonyms: "Canne de Bambou",
    origin: "Synthetic reconstruction",
    extraction_method: "Synthetic reconstruction",
    blending_tip: "Creates a uniquely Asian woody character. Lighter than cedar or sandalwood. Pairs with green tea, hinoki, and yuzu for Japanese compositions. Works in clean, minimalist fragrances.",
    abc_profile: { "woody" => 40, "green" => 30, "fresh" => 20, "aquatic" => 10 }
  },

  # ============= MORE FRUITS =============
  {
    name: "Watermelon", scent_family: :fresh, note_type: :top,
    description: "Juicy, watery, sweet-green summer fruit",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "A juicy, watery-sweet fruit note that bridges aquatic and gourmand families. Has a distinctive green rind note alongside the sweet pink flesh. Calone at very low doses creates part of this effect. Quintessentially summer.",
    characteristics: "juicy, watery, sweet-green, summer, refreshing, playful, nostalgic",
    synonyms: "Pastèque, Anguria, Melon d'Eau",
    origin: "Synthetic reconstruction (Calone, aldehydes, green notes)",
    extraction_method: "Synthetic reconstruction",
    blending_tip: "Build with a tiny amount of Calone, green melon notes, and fruity esters. Pairs with mint, cucumber, and light musks. Works in playful summer fragrances. Keep doses low to avoid a chemical effect.",
    abc_profile: { "fresh" => 40, "aquatic" => 25, "gourmand" => 20, "green" => 15 }
  },
  {
    name: "Melon", scent_family: :fresh, note_type: :top,
    description: "Ripe, juicy, sweet green cantaloupe",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "A ripe, juicy melon note — more honeydew/cantaloupe than watermelon. Has a sweet, slightly musky quality with green rind facets. One of the most popular fruity notes in body care and light fragrances.",
    characteristics: "ripe, juicy, sweet, honeydew, musky, green-rind, summery",
    synonyms: "Cantaloupe, Honeydew, Melon Vert",
    origin: "Synthetic (Calone at trace levels, thioether molecules, fruity esters)",
    extraction_method: "Synthetic reconstruction",
    blending_tip: "The musky-sweet quality pairs well with white florals and musks. Works in fresh-fruity feminine fragrances. Pairs with lily of the valley and clean musks. A key note in many 1990s-2000s fragrances.",
    abc_profile: { "fresh" => 40, "gourmand" => 25, "green" => 20, "aquatic" => 15 }
  },
  {
    name: "Banana", scent_family: :gourmand, note_type: :top,
    description: "Sweet, creamy, tropical ester-rich fruit",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "A sweet, creamy tropical fruit dominated by isoamyl acetate — the classic 'banana' ester. Can range from fresh green banana to overripe and boozy. Has a distinctive lactonic, almost bubblegum quality at high doses.",
    characteristics: "sweet, creamy, tropical, ester-rich, bubblegum-like, playful, distinctive",
    synonyms: "Banane, Banana Peel",
    origin: "Synthetic (isoamyl acetate, amyl butyrate)",
    extraction_method: "Synthetic (isoamyl acetate is the key molecule)",
    blending_tip: "Isoamyl acetate is one of the strongest fruity esters — use sparingly. At low doses adds a creamy warmth. Pairs with coconut and vanilla for tropical compositions. Works in fun, playful gourmand fragrances.",
    abc_profile: { "gourmand" => 50, "fresh" => 25, "green" => 15, "floral" => 10 }
  },
  {
    name: "Blueberry", scent_family: :gourmand, note_type: :top,
    description: "Sweet, slightly tart, blue-purple berry",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "A sweet berry with a distinctive blue-purple character — less tart than blackcurrant, less jammy than raspberry. Has a slightly floral, almost violet-like quality that connects it to the purple floral family.",
    characteristics: "sweet, blue-purple, slightly tart, violet-like, fresh, jammy, subtle",
    synonyms: "Myrtille, Mirtillo",
    origin: "Synthetic reconstruction (ionones, berry esters, violet compounds)",
    extraction_method: "Synthetic reconstruction",
    blending_tip: "The violet-ionone connection creates a natural bridge to violet and iris. Pairs with vanilla, violet, and soft musks. Less assertive than raspberry or blackcurrant. Works in berry-floral compositions.",
    abc_profile: { "gourmand" => 40, "floral" => 25, "fresh" => 20, "green" => 15 }
  },
  {
    name: "Grape", scent_family: :gourmand, note_type: :middle,
    description: "Sweet, winey, muscat, juicy vine fruit",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A sweet, winey fruit with a distinctive muscat character. Red grape is darker and more winey while white grape is lighter and more floral. The fermented aspect connects it to wine and champagne accords.",
    characteristics: "sweet, winey, muscat, juicy, fermented, vine-like, decadent",
    synonyms: "Raisin (fresh), Grappe, Uva",
    origin: "Synthetic reconstruction (methyl anthranilate, linalool, fruity esters)",
    extraction_method: "Synthetic (methyl anthranilate gives concord grape character)",
    blending_tip: "Methyl anthranilate provides the distinctive concord grape character. Linalool adds muscat quality. Pairs with wine and champagne accords. Works in decadent, winey-fruity compositions.",
    abc_profile: { "gourmand" => 45, "floral" => 20, "fresh" => 20, "green" => 15 }
  },
  {
    name: "Rhubarb", scent_family: :green, note_type: :top,
    description: "Tart, crisp, stalky green-fruity note",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "A distinctive tart, green-fruity note with a crisp, almost metallic freshness. Bridges green and fruity families with its unique sour character. Has a juicy, slightly vegetal quality that is both fresh and slightly gourmand.",
    characteristics: "tart, crisp, stalky, green-fruity, metallic, sour, refreshing",
    synonyms: "Rhubarbe, Rabarbaro",
    origin: "Rheum spp., synthetic reconstruction",
    extraction_method: "Synthetic reconstruction or CO2 extraction",
    blending_tip: "Adds an unusual tart-green freshness. Pairs with rose for a classic English garden combination (rhubarb and rose). Works with strawberry for a crumble-inspired gourmand. The tartness cuts sweetness effectively.",
    abc_profile: { "green" => 40, "fresh" => 25, "gourmand" => 20, "citrus" => 15 }
  },
  {
    name: "Bergamot Leaf", scent_family: :green, note_type: :top,
    description: "Aromatic, petitgrain-like, bitter-green citrus leaf",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "The leaf of the bergamot tree — more green, bitter, and herbal than the fruit peel. Has a petitgrain-like character with a distinctive bergamot-citrus undertone. Bridges the citrus and green families elegantly.",
    characteristics: "aromatic, bitter-green, herbal, citrus-leaf, elegant, dry, refined",
    synonyms: "Feuille de Bergamote",
    origin: "Citrus bergamia leaves, Calabria",
    extraction_method: "Steam distillation of leaves",
    blending_tip: "Use when you want bergamot character but greener and less sweet. Pairs with petitgrain and neroli for a tricolor bergamot effect (peel, leaf, flower). Works in green-citrus and tea compositions.",
    abc_profile: { "green" => 40, "citrus" => 30, "fresh" => 20, "floral" => 10 }
  },

  # ============= MORE SPICES & HERBS =============
  {
    name: "Caraway", scent_family: :spicy, note_type: :top, cas_number: "8000-42-8",
    description: "Warm, sweet, rye-bread aromatic seed",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "A warm, aromatic spice with a distinctive carvone character (shared with dill and spearmint). Has a sweet, slightly anise-like warmth that evokes rye bread and Eastern European cuisine. Unique and underused in perfumery.",
    characteristics: "warm, sweet, rye-bread, aromatic, anise-like, unique, Eastern European",
    synonyms: "Carvi, Cumino dei Prati, Kümmel",
    origin: "Carum carvi, Netherlands, Finland, Egypt",
    extraction_method: "Steam distillation of seeds",
    blending_tip: "The carvone note creates interesting connections with spearmint and dill. Use sparingly for an unusual spicy warmth. Pairs with leather and tobacco for distinctive aromatic-gourmand compositions.",
    abc_profile: { "spicy" => 40, "fresh" => 25, "gourmand" => 20, "green" => 15 }
  },
  {
    name: "Wasabi", scent_family: :spicy, note_type: :top,
    description: "Sharp, sinus-clearing, green-hot Japanese",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :powerful,
    olfactive_profile: "An intensely sharp, sinus-clearing note with a distinctive green-hot character. Unlike chili heat (capsaicin), wasabi heat is volatile and hits the nose directly. Has an allyl isothiocyanate pungency similar to horseradish and mustard.",
    characteristics: "sharp, green-hot, pungent, Japanese, sinus-clearing, volatile, distinctive",
    synonyms: "Japanese Horseradish, Wasabia japonica",
    origin: "Wasabia japonica, Japan (real wasabi is extremely rare)",
    extraction_method: "Synthetic (allyl isothiocyanate) or CO2 extraction",
    blending_tip: "An avant-garde note — use at trace levels for a sharp, clearing effect. Adds an unusual green heat to compositions. Pairs with yuzu, green tea, and hinoki for Japanese-inspired fragrances.",
    abc_profile: { "spicy" => 45, "green" => 30, "fresh" => 15, "citrus" => 10 }
  },
  {
    name: "Szechuan Pepper", scent_family: :spicy, note_type: :top,
    description: "Tingling, citrusy, numbing exotic pepper",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Not a true pepper — a citrusy, almost bergamot-like spice with a unique tingling, numbing effect (from hydroxy-alpha-sanshool). Has a lemony-floral quality unusual among spices. Increasingly popular in niche perfumery.",
    characteristics: "tingling, citrusy, numbing, lemony, floral-spice, electric, modern",
    synonyms: "Sichuan Pepper, Timut Pepper, Sansho, Zanthoxylum",
    origin: "Zanthoxylum spp., China, Nepal, Japan",
    extraction_method: "CO2 extraction or steam distillation",
    blending_tip: "The citrusy-tingling character is unique. Timut pepper (Nepal) has a stronger passionfruit-grapefruit facet. Pairs with bergamot, citrus, and light woods. Creates a modern, electric-fresh spicy effect.",
    abc_profile: { "spicy" => 35, "citrus" => 30, "fresh" => 20, "green" => 15 }
  },
  {
    name: "Marjoram", scent_family: :fresh, note_type: :top, cas_number: "8015-01-8",
    description: "Sweet, warm, herbaceous aromatic with camphor",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "A sweet, warm herbal note softer than oregano. Has a camphoraceous freshness with a distinctive warmth. Sweet marjoram is gentler and more refined than wild marjoram (oregano). A classical aromatic herb note.",
    characteristics: "sweet, warm, herbaceous, camphoraceous, gentle, aromatic, classical",
    synonyms: "Marjolaine, Maggiorana, Origanum majorana",
    origin: "Origanum majorana, Egypt, Mediterranean, Turkey",
    extraction_method: "Steam distillation of flowering herb",
    blending_tip: "Softer than oregano, warmer than thyme. Adds a gentle herbal warmth. Pairs with lavender, rosemary, and citrus for Provençal compositions. Works in aromatic-fougere fragrances.",
    abc_profile: { "fresh" => 35, "green" => 25, "spicy" => 25, "woody" => 15 }
  },

  # ============= MORE RESINS & INCENSE =============
  {
    name: "Dragon's Blood", scent_family: :oriental, note_type: :base,
    description: "Dark, sweet, exotic crimson resin",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :strong,
    olfactive_profile: "A mysterious dark red resin with a sweet, slightly smoky, vanillic character. Has a complex, almost metallic warmth with amber and berry-like facets. Used in incense and rituals across cultures for millennia.",
    characteristics: "dark, sweet, smoky, vanillic, metallic, mysterious, crimson",
    synonyms: "Sang de Dragon, Sangre de Drago, Dracaena Resin",
    origin: "Dracaena / Daemonorops spp., Socotra, Southeast Asia, South America",
    extraction_method: "Collection of raw resin, tincture or CO2 extraction",
    blending_tip: "Adds a mysterious, dark-sweet resinous depth. The crimson color is evocative. Pairs with oud, frankincense, and saffron for exotic accords. Works in dark, ritualistic compositions.",
    abc_profile: { "oriental" => 45, "amber" => 25, "gourmand" => 15, "spicy" => 15 }
  },
  {
    name: "Peru Balsam", scent_family: :oriental, note_type: :base, cas_number: "8007-00-9",
    description: "Sweet, vanilla-cinnamic, warm dark balsam",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "A rich, dark balsam with a sweet vanillic-cinnamic character. Has warm, slightly smoky facets with a honey-like sweetness. One of the classic balsamic fixatives in perfumery. Now restricted by IFRA due to sensitization potential.",
    characteristics: "sweet, vanillic, cinnamic, warm, dark, honeyed, balsamic",
    synonyms: "Baume du Pérou, Balsamo del Peru, Myroxylon",
    origin: "Myroxylon balsamum var. pereirae, El Salvador, Central America",
    extraction_method: "Collection of raw balsam from scored tree trunks",
    blending_tip: "A classic fixative with a sweet, warm vanillic character. IFRA restricted — use within guidelines. Adds a dark warmth to Oriental bases. Pairs with vanilla, benzoin, and dark spices.",
    abc_profile: { "oriental" => 40, "gourmand" => 25, "amber" => 20, "spicy" => 15 }
  },
  {
    name: "Tolu Balsam", scent_family: :oriental, note_type: :base, cas_number: "9000-64-0",
    description: "Sweet, warm, hyacinth-like cinnamic balsam",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "A sweet, warm balsam similar to Peru balsam but lighter and with a distinctive hyacinth-like, floral quality. Has a cinnamic-vanillic sweetness that is elegant and less heavy. Less allergenic than Peru balsam.",
    characteristics: "sweet, warm, hyacinth-like, cinnamic, elegant, lighter, floral-balsamic",
    synonyms: "Baume de Tolu, Myroxylon toluiferum",
    origin: "Myroxylon balsamum var. balsamum, Colombia, Venezuela",
    extraction_method: "Collection of raw balsam from tree",
    blending_tip: "A more elegant, floral alternative to Peru balsam. The hyacinth-like facet adds an unexpected floral dimension. Pairs with florals, benzoin, and vanilla. Works in softer Oriental compositions.",
    abc_profile: { "oriental" => 40, "floral" => 20, "gourmand" => 20, "amber" => 20 }
  },

  # ============= MORE GOURMAND =============
  {
    name: "Maple", scent_family: :gourmand, note_type: :base,
    description: "Sweet, warm, buttery, distinctly Canadian syrup",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A warm, buttery sweetness that is distinctly different from caramel or honey. Has a slightly smoky, woody undertone from the maple wood connection. The cyclotene molecule provides much of the maple character.",
    characteristics: "sweet, buttery, woody-sweet, smoky, Canadian, warm, autumnal",
    synonyms: "Sirop d'Érable, Maple Syrup",
    origin: "Synthetic reconstruction (cyclotene, sotolon, maltol)",
    extraction_method: "Synthetic (cyclotene and sotolon are key molecules)",
    blending_tip: "Sotolon and cyclotene create the maple syrup effect. Adds a woody-sweet warmth different from caramel. Pairs with tobacco, vanilla, and warm spices. Excellent for autumn-themed gourmand compositions.",
    abc_profile: { "gourmand" => 55, "woody" => 20, "amber" => 15, "spicy" => 10 }
  },
  {
    name: "Dulce de Leche", scent_family: :gourmand, note_type: :base,
    description: "Rich, milky, caramelized Latin sweet",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A rich, lactonic-caramel note that is distinctly milky and creamy. Deeper than regular caramel with a milk-toffee quality. Has a warm, comforting character associated with Latin American confections.",
    characteristics: "rich, milky, caramelized, toffee, creamy, warm, comforting",
    synonyms: "Milk Caramel, Cajeta, Confiture de Lait",
    origin: "Synthetic (lactones, caramel accords, vanillin)",
    extraction_method: "Synthetic reconstruction",
    blending_tip: "Build with gamma-decalactone (milky), ethyl maltol (sweet), and caramel molecules. The lactonic quality differentiates from plain caramel. Pairs with vanilla, coffee, and warm spices.",
    abc_profile: { "gourmand" => 65, "oriental" => 15, "musk" => 10, "amber" => 10 }
  },
  {
    name: "Hazelnut", scent_family: :gourmand, note_type: :middle,
    description: "Roasted, sweet-nutty, warm Nutella-like",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A warm, roasted nut with a distinctive sweet character. The key molecule filbertone gives it its characteristic hazelnut identity. Has a slightly woody, earthy facet. Instantly evokes Nutella and gianduja chocolate.",
    characteristics: "roasted, nutty, sweet, woody, earthy, Nutella-like, warm",
    synonyms: "Noisette, Nocciola, Filbert",
    origin: "Synthetic (filbertone / 5-methyl-2-hepten-4-one)",
    extraction_method: "Synthetic (filbertone is the key molecule)",
    blending_tip: "Filbertone is extremely powerful — use at trace levels. Pairs with coffee, chocolate, and vanilla for gianduja-inspired compositions. Works with praline for a nutty gourmand base.",
    abc_profile: { "gourmand" => 55, "woody" => 20, "oriental" => 15, "green" => 10 }
  },
  {
    name: "Popcorn", scent_family: :gourmand, note_type: :middle,
    description: "Buttery, roasted, distinctive cinema snack",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A distinctive buttery, toasted corn note with a slightly sweet, almost caramel character. The key molecule 2-acetyl-1-pyrroline is also found in basmati rice and bread crust. An unusual but increasingly popular gourmand note.",
    characteristics: "buttery, roasted, corn-like, warm, nostalgic, cinema, distinctive",
    synonyms: "Popcorn Note, Maïs Grillé",
    origin: "Synthetic (2-acetyl-1-pyrroline, diacetyl, buttery molecules)",
    extraction_method: "Synthetic (Maillard reaction products)",
    blending_tip: "2-Acetyl-1-pyrroline is incredibly potent — use at extreme dilution. Adds an unusual, cozy gourmand warmth. Pairs with caramel, butter, and soft musks. Works in playful, nostalgic compositions.",
    abc_profile: { "gourmand" => 60, "amber" => 15, "musk" => 15, "spicy" => 10 }
  },
  {
    name: "Milk", scent_family: :gourmand, note_type: :base,
    description: "Creamy, lactonic, warm, comforting skin-like",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :soft,
    olfactive_profile: "A creamy, lactonic note that evokes warm milk and skin. Gamma and delta-lactones at various chain lengths create the milky character. Has a comforting, intimate quality that is both gourmand and skin-like.",
    characteristics: "creamy, lactonic, warm, comforting, skin-like, intimate, maternal",
    synonyms: "Lait, Latte, Lactonic Accord",
    origin: "Synthetic (gamma-decalactone, delta-decalactone, lactones)",
    extraction_method: "Synthetic (lactone family of molecules)",
    blending_tip: "Gamma-decalactone is the key milky molecule. At low doses creates a skin-like warmth. At higher doses becomes distinctly milky/creamy. Pairs with vanilla, peach, and musks. Key in 'skin scent' compositions.",
    abc_profile: { "gourmand" => 45, "musk" => 25, "oriental" => 15, "floral" => 15 }
  },

  # ============= MORE EARTHY & UNUSUAL =============
  {
    name: "Truffle", scent_family: :chypre, note_type: :base,
    description: "Earthy, musky, umami, luxurious fungal note",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :strong,
    olfactive_profile: "An intensely earthy, slightly sulfurous note with a musky, animalic quality. Black truffle is earthier and more pungent while white truffle is garlicky and more refined. Dimethyl sulfide contributes to its unique character.",
    characteristics: "earthy, musky, umami, sulfurous, luxurious, animalic, pungent",
    synonyms: "Truffe, Tartufo, Tuber melanosporum",
    origin: "Tuber spp., synthetic reconstruction (dimethyl sulfide, bis(methylthio)methane)",
    extraction_method: "CO2 extraction or synthetic reconstruction",
    blending_tip: "An avant-garde note for niche perfumery. Use at extreme dilution. Pairs with oud, leather, and dark woods. Creates an unusual earthy-luxurious effect. The sulfur compounds add complexity.",
    abc_profile: { "chypre" => 30, "musk" => 25, "woody" => 25, "gourmand" => 20 }
  },
  {
    name: "Soil", scent_family: :chypre, note_type: :base,
    description: "Rich, damp, fertile earth after rain",
    volatility: :low_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "The scent of rich, damp earth — geosmin is the key molecule, also responsible for the smell of rain on dry earth (petrichor). Has a beet-like, root-vegetable quality at higher concentrations. Primordial and grounding.",
    characteristics: "rich, damp, fertile, petrichor, beet-like, primordial, grounding",
    synonyms: "Terre, Terra, Earth, Geosmin",
    origin: "Synthetic (geosmin — produced by Streptomyces bacteria in nature)",
    extraction_method: "Synthetic (geosmin is detected at parts per trillion)",
    blending_tip: "Geosmin is one of the most powerful odorants known — detectable at 5 parts per trillion. Use at extreme dilution. Adds an earthy, after-rain quality. Pairs with vetiver, moss, and rain accords.",
    abc_profile: { "chypre" => 35, "green" => 25, "woody" => 20, "aquatic" => 20 }
  },
  {
    name: "Smoke", scent_family: :woody, note_type: :base,
    description: "Campfire, burnt wood, pyrogenic warmth",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :strong,
    olfactive_profile: "A complex pyrogenic note combining the warmth of burning wood with a slightly acrid, creosote-like edge. Guaiacol, cresols, and birch tar provide the smoky character. Can range from gentle fireside to intense bonfire.",
    characteristics: "campfire, burnt-wood, warm, acrid, creosote, primitive, atmospheric",
    synonyms: "Fumée, Fumo, Birch Tar, Cade",
    origin: "Birch tar oil, cade oil (Juniperus oxycedrus), guaiacol, synthetic",
    extraction_method: "Destructive distillation of wood (birch tar) or synthetic (guaiacol)",
    blending_tip: "Birch tar and cade oil are the traditional smoke materials. Guaiacol is the key synthetic. Use sparingly — very powerful. Pairs with leather, tobacco, and whisky. Essential in campfire and bonfire accords.",
    abc_profile: { "woody" => 35, "oriental" => 25, "spicy" => 20, "amber" => 20 }
  },

  # ============= TEA NOTES =============
  {
    name: "Black Tea", scent_family: :fresh, note_type: :middle,
    description: "Tannic, malty, warm, British breakfast comfort",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A warm, malty, tannic note with a slightly smoky, woody quality. Different from green tea — deeper, more oxidized, with a distinctive biscuit-like warmth. Evokes English teatime, libraries, and rainy afternoons.",
    characteristics: "tannic, malty, warm, smoky, biscuit-like, British, comforting",
    synonyms: "Thé Noir, Tè Nero, English Tea",
    origin: "Camellia sinensis (fully oxidized), synthetic reconstruction",
    extraction_method: "CO2 extraction or synthetic reconstruction",
    blending_tip: "Build with linalool, geraniol, and rose oxide for the tea character. Add a smoky-woody facet. Pairs with bergamot (Earl Grey!), rose, and honey. Works in warm, comforting, British-inspired compositions.",
    abc_profile: { "fresh" => 25, "woody" => 25, "green" => 20, "gourmand" => 15, "spicy" => 15 }
  },
  {
    name: "White Tea", scent_family: :fresh, note_type: :top,
    description: "Delicate, airy, barely-there green tea",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :soft,
    olfactive_profile: "The most delicate tea note — barely oxidized, with an ethereal, almost transparent green quality. Lighter and more subtle than green tea with a slight sweetness and a clean, meditative calm.",
    characteristics: "delicate, airy, ethereal, transparent, clean, meditative, subtle",
    synonyms: "Thé Blanc, White Peony Tea, Silver Needle Tea",
    origin: "Camellia sinensis (minimal oxidation), Fujian (China), synthetic reconstruction",
    extraction_method: "Synthetic reconstruction",
    blending_tip: "The lightest, most ethereal tea note. Build with a subtle green note, clean musks, and a trace of Hedione. Pairs with bamboo, lotus, and light woods. Perfect for minimalist, Asian-inspired compositions.",
    abc_profile: { "fresh" => 35, "green" => 30, "floral" => 20, "aquatic" => 15 }
  },
  {
    name: "Mate", scent_family: :green, note_type: :middle,
    description: "Smoky, herbaceous, South American green leaf",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A smoky, herbaceous green note that evokes South American culture. The roasted leaves have a distinctive character combining green freshness with a smoky, slightly bitter warmth. Different from Asian teas — more robust and earthy.",
    characteristics: "smoky, herbaceous, South American, robust, earthy, bitter-green, cultural",
    synonyms: "Yerba Mate, Maté, Ilex paraguariensis",
    origin: "Ilex paraguariensis, Argentina, Paraguay, Brazil",
    extraction_method: "CO2 extraction or synthetic reconstruction",
    blending_tip: "Adds a distinctive South American green character. The smoky-green quality is unique among tea notes. Pairs with vetiver, tobacco, and leather. Works in rugged, outdoor compositions.",
    abc_profile: { "green" => 35, "fresh" => 25, "woody" => 20, "spicy" => 20 }
  },

  # ============= MORE AQUATIC =============
  {
    name: "Seashell", scent_family: :aquatic, note_type: :base,
    description: "Mineral, calcium, slightly iodic coastal",
    volatility: :low_volatility, longevity: :medium_longevity, intensity: :soft,
    olfactive_profile: "A mineral, almost chalky note that captures the scent inside a seashell — a combination of calcium, slight saltiness, and a faint marine-iodic quality. Has a dry, bleached character distinct from wet marine notes.",
    characteristics: "mineral, calcium, chalky, iodic, dry, bleached, coastal",
    synonyms: "Coquillage, Conchiglia, Shell",
    origin: "Synthetic reconstruction (mineral-marine accord)",
    extraction_method: "Synthetic reconstruction",
    blending_tip: "A subtle, textural note. Adds a mineral dryness to marine compositions. Pairs with ambergris, driftwood, and sea salt. Creates a more textured, realistic coastal feeling than ozonic notes alone.",
    abc_profile: { "aquatic" => 40, "musk" => 25, "fresh" => 20, "woody" => 15 }
  },

  # ============= CANNABIS / HEMP =============
  {
    name: "Cannabis", scent_family: :green, note_type: :middle,
    description: "Herbaceous, skunky, green, dank aromatic",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "A distinctive herbaceous-green note with a characteristic dank, slightly skunky quality. The terpene profile (myrcene, caryophyllene, limonene) gives it a complex, multi-faceted aroma. Increasingly popular in niche perfumery.",
    characteristics: "herbaceous, dank, skunky, green, terpenic, complex, bold",
    synonyms: "Hemp, Chanvre, Cannabis Sativa",
    origin: "Cannabis sativa, synthetic reconstruction (terpene blends)",
    extraction_method: "CO2 extraction (from hemp) or synthetic terpene blends",
    blending_tip: "Use hemp-derived terpene blends for legal compliance. The myrcene-caryophyllene base creates the character. Pairs with patchouli, vetiver, and oud. Works in transgressive, modern niche compositions.",
    abc_profile: { "green" => 40, "spicy" => 25, "woody" => 20, "fresh" => 15 }
  },

  # ============= POWDER & TEXTILE =============
  {
    name: "Powder", scent_family: :musk, note_type: :base,
    description: "Soft, cosmetic, face-powder iris-heliotrope",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :soft,
    olfactive_profile: "The comforting scent of cosmetic face powder — a blend of iris, heliotrope, and soft musks that creates a distinctive powdery-sweet, slightly vanillic warmth. Associated with vintage femininity, comfort, and intimacy.",
    characteristics: "soft, cosmetic, powdery, vanillic, vintage, intimate, comforting",
    synonyms: "Poudre, Cipria, Face Powder",
    origin: "Accord of iris, heliotropin, musks, and violet",
    extraction_method: "Accord of natural and synthetic materials",
    blending_tip: "Build with orris butter, heliotropin, and soft musks. Methyl ionone adds the violet-powder facet. Pairs with iris, vanilla, and musk. Essential in powdery-floral and vintage-inspired compositions.",
    abc_profile: { "musk" => 30, "floral" => 30, "oriental" => 20, "gourmand" => 20 }
  },
  {
    name: "Linen", scent_family: :musk, note_type: :base,
    description: "Clean, airy, sun-dried fabric freshness",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :soft,
    olfactive_profile: "The scent of freshly laundered, sun-dried linen. A clean, airy note combining white musks, aldehydes, and a subtle ozonic freshness. Universally associated with cleanliness, comfort, and domestic tranquility.",
    characteristics: "clean, airy, sun-dried, fresh, laundry, comforting, white",
    synonyms: "Lin, Clean Laundry, Fresh Sheets",
    origin: "Accord of white musks, aldehydes, and ozonic notes",
    extraction_method: "Synthetic accord",
    blending_tip: "Build with Galaxolide, Calone (trace), and clean aldehydes. Add a touch of Hedione for airiness. The archetype of 'clean' perfumery. Pairs with white tea, cotton flower, and light woods.",
    abc_profile: { "musk" => 40, "fresh" => 30, "floral" => 15, "aquatic" => 15 }
  },

  # ============= MORE GREEN =============
  {
    name: "Cucumber", scent_family: :green, note_type: :top,
    description: "Cool, watery, crisp, refreshing green vegetable",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :soft,
    olfactive_profile: "A cool, watery-green note with a distinctive crispness. The key molecule (2E,6Z)-nonadienal provides the characteristic cucumber freshness. Has a clean, spa-like quality that is both green and aquatic.",
    characteristics: "cool, watery, crisp, refreshing, spa-like, clean, green",
    synonyms: "Concombre, Cetriolo",
    origin: "Synthetic ((2E,6Z)-nonadienal)",
    extraction_method: "Synthetic (nonadienal is the key cucumber molecule)",
    blending_tip: "Adds a cool, spa-like freshness. Pairs with violet leaf, melon, and white tea. Works in fresh, clean, wellness-inspired compositions. The watery-green quality bridges green and aquatic families.",
    abc_profile: { "green" => 40, "aquatic" => 25, "fresh" => 25, "floral" => 10 }
  },
  {
    name: "Tomato Leaf", scent_family: :green, note_type: :top,
    description: "Sharp, herbal, distinctive vine-green note",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :strong,
    olfactive_profile: "One of the most distinctive green notes — the sharp, herbal character of a fresh tomato vine. Has a metallic, almost sulfurous quality that is both vegetal and surprisingly elegant in perfumery contexts.",
    characteristics: "sharp, herbal, vine-green, metallic, sulfurous, distinctive, vegetal",
    synonyms: "Feuille de Tomate, Foglia di Pomodoro",
    origin: "Synthetic (cis-3-hexenal, leaf alcohol, green notes)",
    extraction_method: "Synthetic reconstruction",
    blending_tip: "An unusual, avant-garde green note. Use sparingly. Pairs with basil, fig, and green herbs for a Mediterranean garden accord. Works in unexpected combinations with florals.",
    abc_profile: { "green" => 55, "fresh" => 20, "spicy" => 15, "citrus" => 10 }
  },

  # ============= FIRMENICH CAPTIVE-INSPIRED =============
  {
    name: "Dreamwood", scent_family: :woody, note_type: :base,
    description: "Creamy, milky, sustainable sandalwood alternative",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "A Firmenich biotech ingredient designed as a sustainable sandalwood alternative. Has a creamy, milky-woody character with a soft, slightly powdery warmth. Captures the essence of Mysore sandalwood without the environmental cost.",
    characteristics: "creamy, milky, sustainable, sandalwood-like, powdery, warm, soft",
    synonyms: "Dreamwood by Firmenich",
    origin: "Synthetic — Firmenich (produced via white biotechnology)",
    extraction_method: "Biosynthesis",
    blending_tip: "A sustainable alternative when Mysore sandalwood is too expensive or unavailable. Has a cleaner, less complex character than natural sandalwood. Works in creamy-woody and Oriental compositions.",
    abc_profile: { "woody" => 50, "musk" => 20, "oriental" => 15, "gourmand" => 15 }
  },

  # ============= FOOD-ADJACENT =============
  {
    name: "Bread Crust", scent_family: :gourmand, note_type: :middle,
    description: "Yeasty, warm, golden Maillard reaction",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A distinctive warm, yeasty note capturing the golden crust of freshly baked bread. The Maillard reaction products (pyrazines, furanones) create a uniquely comforting, baked quality. Both savory and slightly sweet.",
    characteristics: "yeasty, warm, golden, baked, Maillard, comforting, crusty",
    synonyms: "Croûte de Pain, Crosta di Pane",
    origin: "Synthetic (2-acetyl-1-pyrroline, maltol, pyrazines)",
    extraction_method: "Synthetic (Maillard reaction products)",
    blending_tip: "2-Acetyl-1-pyrroline at trace levels creates the bread-crust character (same molecule as popcorn and basmati rice). Pairs with butter, hay, and wheat accords. Works in artisanal, bakery-inspired gourmand compositions.",
    abc_profile: { "gourmand" => 55, "amber" => 20, "musk" => 15, "spicy" => 10 }
  },
  {
    name: "Butter", scent_family: :gourmand, note_type: :base,
    description: "Rich, creamy, diacetyl-driven dairy warmth",
    volatility: :low_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A rich, creamy dairy note dominated by diacetyl — the molecule responsible for the buttery character. At low doses adds a creamy warmth; at higher doses becomes distinctly buttery. Has a comforting, rich quality.",
    characteristics: "rich, creamy, dairy, warm, diacetyl, comforting, indulgent",
    synonyms: "Beurre, Burro",
    origin: "Synthetic (diacetyl, acetoin, lactones)",
    extraction_method: "Synthetic (diacetyl is the key molecule)",
    blending_tip: "Diacetyl is the classic butter molecule — use sparingly. Adds a rich, creamy warmth. Pairs with tuberose (which has natural buttery facets) and gourmand notes. Works in baked-goods-inspired compositions.",
    abc_profile: { "gourmand" => 55, "musk" => 20, "oriental" => 15, "floral" => 10 }
  },

  # ============= ADDITIONAL NOTES =============
  {
    name: "Champaca", scent_family: :floral, note_type: :middle, cas_number: "8015-65-4",
    description: "Exotic, tea-like, rich golden Indian flower",
    volatility: :medium_volatility, longevity: :long_longevity, intensity: :strong,
    olfactive_profile: "An exotic, richly complex Indian flower with a tea-like, slightly fruity quality. Has a warm, sweet character with green and spicy facets. Revered in Indian perfumery and temple worship. The golden-orange flowers have extraordinary complexity.",
    characteristics: "exotic, tea-like, golden, complex, spicy, fruity, sacred",
    synonyms: "Champak, Michelia champaca, Magnolia champaca",
    origin: "Magnolia champaca, India, Southeast Asia",
    extraction_method: "Solvent extraction (absolute) or CO2 extraction",
    blending_tip: "One of the great Indian florals. The tea-like quality is unique. Pairs with sandalwood, jasmine sambac, and turmeric for Indian-inspired compositions. The absolute is expensive but transformative.",
    abc_profile: { "floral" => 50, "oriental" => 20, "spicy" => 15, "green" => 15 }
  },
  {
    name: "Davana", scent_family: :oriental, note_type: :middle, cas_number: "8016-03-3",
    description: "Fruity, wine-like, complex Indian herb",
    volatility: :medium_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A unique Indian herb with a fruity, almost wine-like, dried-fruit character. Has a warm, balsamic-sweet quality with apricot and strawberry facets. Unusually, its scent changes depending on the wearer's skin chemistry.",
    characteristics: "fruity, wine-like, dried-fruit, warm, balsamic, personalized, complex",
    synonyms: "Artemisia pallens",
    origin: "Artemisia pallens, Southern India (Mysore region)",
    extraction_method: "Steam distillation of flowering herb",
    blending_tip: "One of the most personal materials — smells different on each person. The dried-fruit character is unique among herbs. Pairs with rose, saffron, and sandalwood for Indian accords. Used in traditional Indian attars.",
    abc_profile: { "oriental" => 35, "gourmand" => 25, "floral" => 20, "spicy" => 20 }
  },
  {
    name: "Immortelle", scent_family: :oriental, note_type: :middle, cas_number: "8023-95-8",
    description: "Warm, curry-like, maple-sweet Mediterranean herb",
    volatility: :medium_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A distinctive Mediterranean herb with an unusual curry-like, maple-sweet character. The 'everlasting flower' produces a warm, honeyed, slightly hay-like aroma with a characteristic golden color. Contains italidiones with a unique olfactive profile.",
    characteristics: "warm, curry-like, maple, honeyed, hay-like, golden, Mediterranean",
    synonyms: "Helichrysum, Everlasting Flower, Immortelle de Corse",
    origin: "Helichrysum italicum, Corsica, Sardinia, Balkans",
    extraction_method: "Steam distillation or solvent extraction (absolute)",
    blending_tip: "The curry-maple character is unique in perfumery. Use in small amounts for a warm, golden quality. Pairs with labdanum, honey, and tobacco. Essential in Mediterranean and golden-amber compositions.",
    abc_profile: { "oriental" => 35, "gourmand" => 25, "amber" => 20, "spicy" => 20 }
  },
  {
    name: "Cistus", scent_family: :chypre, note_type: :base, cas_number: "8016-26-0",
    description: "Warm, ambery, leathery Mediterranean rockrose",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :strong,
    olfactive_profile: "The resinous exudate of the Mediterranean rockrose — closely related to labdanum but distinct. Has a warm, ambery, slightly animalic-leathery character. The plant that perfumes the entire Mediterranean maquis landscape.",
    characteristics: "warm, ambery, leathery, animalic, resinous, Mediterranean, wild",
    synonyms: "Rockrose, Labdanum (from Cistus), Ciste",
    origin: "Cistus ladanifer, Spain, Portugal, Corsica, Crete",
    extraction_method: "Steam distillation (oil) or solvent extraction (absolute/resinoid)",
    blending_tip: "Different from labdanum — the essential oil is fresher, more herbal. The absolute is richer and more leathery. Pairs with oakmoss and bergamot for classic chypre. Essential in Mediterranean garrigue-inspired compositions.",
    abc_profile: { "chypre" => 30, "amber" => 25, "woody" => 20, "oriental" => 15, "green" => 10 }
  },
].freeze
