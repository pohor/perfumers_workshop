# Batch 5: Major expansion — filling family gaps and adding widely-used materials.
# Targeting underrepresented families: amber, fougere, aquatic, chypre
# Plus additional florals, woods, spices, and gourmands.

SCENT_NOTES_BATCH5 = [

  # ═══════════════════════════════════════════
  # AMBER / RESINOUS (underrepresented — was 7)
  # ═══════════════════════════════════════════
  {
    name: "Amber Accord", scent_family: :amber, note_type: :base,
    description: "Warm, sweet, resinous — the classic amber blend",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :strong,
    olfactive_profile: "Not a single ingredient but an accord of labdanum, benzoin, vanilla, and styrax. The warm, golden, resinous hug of oriental perfumery. Every perfumer's amber is slightly different.",
    characteristics: "warm, resinous, golden, sweet, enveloping, oriental, classic",
    synonyms: "Ambre, Oriental Base",
    extraction_method: "Accord (blend)",
    blending_tip: "Build with labdanum + benzoin + vanillin + styrax. Adjust ratios for lighter or darker amber. The foundation of all oriental fragrances.",
    abc_profile: { "amber" => 60, "oriental" => 25, "gourmand" => 15 }
  },
  {
    name: "Liquidambar", scent_family: :amber, note_type: :base,
    description: "Sweet, balsamic, cinnamic styrax with a rich, deep warmth",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :strong,
    olfactive_profile: "The resin of the American sweetgum tree. Rich, warm, and balsamic with cinnamic (cinnamon-like) facets. Deeper and more complex than synthetic styrax. Has a caramelized quality. Used in high-end ambers.",
    characteristics: "balsamic, cinnamic, sweet, caramelized, warm, resinous, deep",
    synonyms: "Liquidambar styraciflua, American Styrax, Sweetgum",
    origin: "Liquidambar styraciflua, Honduras, Guatemala, USA",
    extraction_method: "Tapping of oleoresin",
    blending_tip: "Use at 1–4% for a rich, balsamic sweetness. Warmer than benzoin. Pairs with vanilla and labdanum for opulent ambers.",
    abc_profile: { "amber" => 55, "oriental" => 30, "gourmand" => 15 }
  },
  {
    name: "Dammar", scent_family: :amber, note_type: :base,
    description: "Clean, bright, lemony resin with a transparent warmth",
    volatility: :low_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A Southeast Asian tree resin with a distinctive clean, bright, almost lemony character. Less dark than labdanum, less sweet than benzoin. Has a transparent, luminous warmth that's lighter than most resins.",
    characteristics: "clean, bright, lemony, transparent, warm, luminous, light",
    synonyms: "Shorea spp., Cat's Eye Resin",
    origin: "Shorea spp., Indonesia, Malaysia",
    extraction_method: "Solvent extraction of resin",
    blending_tip: "Use at 1–3% for a clean, modern resin effect. Pairs with citrus and light florals. The 'light' amber for transparent compositions.",
    abc_profile: { "amber" => 45, "citrus" => 30, "fresh" => 25 }
  },
  {
    name: "Olibanum", scent_family: :amber, note_type: :base,
    description: "Sacred, smoky, lemony frankincense resin",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "The purest form of frankincense resin (Boswellia sacra). Has a distinctive bright, lemony top note leading to a warm, smoky, balsamic base. Sacred and spiritual. The incense of churches and temples worldwide.",
    characteristics: "sacred, smoky, lemony, balsamic, spiritual, warm, incense",
    synonyms: "Boswellia sacra, Sacred Frankincense, Luban",
    origin: "Boswellia sacra, Oman, Somalia, Yemen",
    extraction_method: "Steam distillation of resin tears",
    blending_tip: "Use at 2–6% for a sacred, incense quality. Pairs with myrrh and sandalwood. The finest quality comes from Oman (Royal Green Hojari).",
    abc_profile: { "amber" => 40, "oriental" => 35, "citrus" => 25 }
  },
  {
    name: "Dragon's Blood Resin", scent_family: :amber, note_type: :base,
    description: "Dark, smoky, sweet, mysterious resin",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :strong,
    olfactive_profile: "A deep red resin from the Dracaena tree. Dark, warm, slightly sweet, and mysterious with smoky and balsamic facets. Has a unique dusty quality. Used in incense and niche perfumery for a dark, ancient effect.",
    characteristics: "dark, smoky, mysterious, sweet, dusty, ancient, red",
    synonyms: "Dracaena spp., Sang Dragon",
    origin: "Dracaena spp., Socotra, Indonesia",
    extraction_method: "Solvent extraction or tincture of resin",
    blending_tip: "Use at 0.5–2% for a dark, ancient depth. Pairs with oud, incense, and patchouli for mystical compositions.",
    abc_profile: { "amber" => 50, "oriental" => 30, "chypre" => 20 }
  },

  # ═══════════════════════════════════════════
  # FOUGERE (underrepresented — was 4)
  # ═══════════════════════════════════════════
  {
    name: "Fougere Accord", scent_family: :fougere, note_type: :middle,
    description: "The classic lavender-coumarin-oakmoss triad",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "The foundational accord of the Fougère family: lavender + oakmoss + coumarin. First realized in Houbigant's Fougère Royale (1882). Creates a fresh, herbal, mossy effect that became the blueprint for men's fragrances.",
    characteristics: "herbal, mossy, fresh, lavender, powdery, classic, masculine",
    synonyms: "Fern Accord",
    extraction_method: "Accord (blend)",
    blending_tip: "Build with lavender + coumarin + evernyl/oakmoss. Add geranium for body and bergamot for sparkle. The DNA of men's perfumery.",
    abc_profile: { "fougere" => 60, "fresh" => 20, "chypre" => 20 }
  },
  {
    name: "Dihydrocoumarin", scent_family: :fougere, note_type: :base,
    description: "Sweet, coconut-tonka, less hay-like than coumarin",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A reduced form of coumarin with a softer, more coconut-like and milky character. Less sharp and hay-like than coumarin. Adds a sweet, creamy warmth. Popular in modern fougères and gourmand-woody fragrances.",
    characteristics: "coconut, milky, sweet, creamy, tonka-like, warm, soft",
    synonyms: "Melilotol, Hydrocoumarins",
    origin: "Synthetic (CAS 119-84-6)",
    extraction_method: "Synthetic",
    blending_tip: "Use at 1–5% for a creamy, coconut-tonka warmth. Softer than coumarin. Pairs with vanilla and musks for a modern base.",
    abc_profile: { "fougere" => 40, "gourmand" => 35, "musk" => 25 }
  },
  {
    name: "Mousse de Chene", scent_family: :fougere, note_type: :base,
    description: "Refined oakmoss extract, earthy, mossy, damp forest",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A purified oakmoss extract with reduced atranol content (IFRA compliant). Retains the earthy, mossy, damp-forest character of traditional oakmoss but cleaner and less allergenic. The bridge between old and modern chypre/fougère perfumery.",
    characteristics: "mossy, earthy, damp, forest, green, refined, classic",
    synonyms: "Oakmoss Absolute (purified)",
    origin: "Evernia prunastri (processed), France, Balkans",
    extraction_method: "Solvent extraction + purification",
    blending_tip: "Use at 0.5–3% for a mossy, forest-floor effect. Pairs with bergamot, patchouli, and coumarin. The core of fougère and chypre compositions.",
    abc_profile: { "fougere" => 40, "chypre" => 40, "green" => 20 }
  },
  {
    name: "Flouve", scent_family: :fougere, note_type: :middle,
    description: "Sweet grass, hay, fresh-cut meadow, coumarin-rich",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :soft,
    olfactive_profile: "Sweet vernal grass (Anthoxanthum odoratum) — the plant that gives meadows their sweet, hay-like scent. Naturally rich in coumarin. Has a fresh green, sweet-grassy character. Evokes lazy summer afternoons in a meadow.",
    characteristics: "grassy, hay-like, sweet, meadow, fresh, coumarin, pastoral",
    synonyms: "Sweet Vernal Grass, Anthoxanthum, Flouve Odorante",
    origin: "Anthoxanthum odoratum, Europe",
    extraction_method: "Absolute or tincture",
    blending_tip: "Use at 1–3% for a natural hay/meadow note. Pairs with lavender, tonka bean, and bergamot for classic fougères.",
    abc_profile: { "fougere" => 45, "green" => 35, "fresh" => 20 }
  },

  # ═══════════════════════════════════════════
  # AQUATIC (underrepresented — was 11)
  # ═══════════════════════════════════════════
  {
    name: "Marine Accord", scent_family: :aquatic, note_type: :middle,
    description: "Salt, ozone, kelp — the smell of the ocean",
    volatility: :medium_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "An accord constructed to evoke the ocean. Combines calone, salt notes, and ozonic molecules. The salty, mineral, slightly iodine scent of the sea. Different from 'fresh' — aquatic is specifically oceanic, briny, and marine.",
    characteristics: "salty, briny, oceanic, mineral, iodine, ozone, coastal",
    synonyms: "Ocean Accord, Sea Breeze Accord",
    extraction_method: "Accord (blend)",
    blending_tip: "Build with Calone (tiny dose) + Sea Salt accord + ozonic molecules + ambergris (Ambroxan). Add driftwood for a beach effect.",
    abc_profile: { "aquatic" => 70, "fresh" => 20, "musk" => 10 }
  },
  {
    name: "Algae", scent_family: :aquatic, note_type: :middle,
    description: "Green, marine, iodine, salty ocean vegetable",
    volatility: :medium_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "The green, salty, iodine-rich scent of seaweed and kelp. More vegetal and darker than sea salt. Has an umami, almost savory quality. Used to create realistic oceanic accords, especially in niche perfumery.",
    characteristics: "green, marine, iodine, salty, vegetal, umami, oceanic",
    synonyms: "Seaweed Absolute, Kelp, Fucus",
    origin: "Various marine algae, coasts worldwide",
    extraction_method: "Solvent extraction or CO2",
    blending_tip: "Use at 0.5–2% for a realistic marine effect. Pairs with calone, driftwood, and ambergris. Adds depth to aquatic fragrances.",
    abc_profile: { "aquatic" => 60, "green" => 25, "chypre" => 15 }
  },
  {
    name: "Helional", scent_family: :aquatic, note_type: :middle,
    description: "Green, aquatic, metallic with a haystack-ozonic facet",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A key molecule for creating the 'dewy garden after rain' effect. Has an ozonic, fresh, slightly metallic and green character. More sophisticated and less brash than Calone. The molecule behind many 'fresh' and 'clean' scents.",
    characteristics: "ozonic, metallic, green, dewy, rain, fresh, clean",
    synonyms: "Alpha-Methyl-3,4-Methylenedioxy Hydrocinnamaldehyde",
    origin: "Synthetic (CAS 11066-49-2)",
    extraction_method: "Synthetic",
    blending_tip: "Use at 1–5% for a dewy-green-aquatic effect. Less harsh than Calone. Pairs with florals and green notes for 'garden rain' compositions.",
    abc_profile: { "aquatic" => 45, "green" => 30, "fresh" => 25 }
  },
  {
    name: "Cascalone", scent_family: :aquatic, note_type: :middle,
    description: "Modern aquatic, watermelon-magnolia with transparency",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "Firmenich's modern replacement for Calone. Has a similar watermelon-marine character but cleaner, more transparent, and with a beautiful magnolia-like floral facet. The evolution of the aquatic note for the 21st century.",
    characteristics: "watermelon, magnolia, transparent, modern, clean, aquatic, soft",
    synonyms: "Firmenich Modern Aquatic",
    origin: "Synthetic — Firmenich",
    extraction_method: "Synthetic",
    blending_tip: "Use at 0.5–3% for a modern aquatic effect without Calone's harshness. Pairs with magnolia, white tea, and Ambroxan.",
    abc_profile: { "aquatic" => 55, "floral" => 25, "fresh" => 20 }
  },

  # ═══════════════════════════════════════════
  # CHYPRE (underrepresented — was 13)
  # ═══════════════════════════════════════════
  {
    name: "Chypre Accord", scent_family: :chypre, note_type: :base,
    description: "The classic bergamot-labdanum-oakmoss triad",
    volatility: :medium_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "The foundational accord of the Chypre family, created by Coty in 1917: bergamot + oakmoss + labdanum (patchouli). Creates a warm, mossy, slightly bitter contrast between citrus freshness and earthy depth.",
    characteristics: "mossy, citrus, earthy, warm, bitter, sophisticated, classic",
    synonyms: "Cyprus Accord",
    extraction_method: "Accord (blend)",
    blending_tip: "Build with bergamot + evernyl/oakmoss + labdanum + patchouli. The DNA of sophisticated unisex perfumery.",
    abc_profile: { "chypre" => 60, "citrus" => 20, "oriental" => 20 }
  },
  {
    name: "Isobutyl Quinoline", scent_family: :chypre, note_type: :base,
    description: "Dark, leathery, smoky, green-metallic",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :strong,
    olfactive_profile: "The quintessential leather molecule. Has a dark, smoky, green-metallic quality that creates an unmistakable leather effect. Present in virtually every leather fragrance. In small amounts adds sophistication. Overdosed becomes medicinal.",
    characteristics: "leathery, smoky, dark, metallic, green, bitter, sophisticated",
    synonyms: "IBQ, Leather Quinoline",
    origin: "Synthetic (CAS 97-51-8)",
    extraction_method: "Synthetic",
    blending_tip: "Use at 0.1–1% for a leather effect. Essential in cuir accords. Pairs with birch tar, styrax, and labdanum.",
    abc_profile: { "chypre" => 55, "oriental" => 25, "woody" => 20 }
  },
  {
    name: "Genet Absolute", scent_family: :chypre, note_type: :middle,
    description: "Dark, honeyed, animalic floral with a leathery depth",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "The absolute of broom flowers (Spartium/Genista). Has a dark, honeyed, almost animalic floral quality with leathery and tobacco facets. One of the darkest naturals. Bridges floral and animalic. Used in classic chypres and dark florals.",
    characteristics: "dark, honeyed, animalic, leathery, tobacco, floral, dirty",
    synonyms: "Broom Absolute, Spartium junceum, Genêt",
    origin: "Spartium junceum, France, Spain, Morocco",
    extraction_method: "Solvent extraction of flowers",
    blending_tip: "Use at 0.5–2% for a dark, animalic floral depth. Pairs with oakmoss, leather, and labdanum in classic chypre compositions.",
    abc_profile: { "chypre" => 40, "floral" => 30, "oriental" => 30 }
  },

  # ═══════════════════════════════════════════
  # ADDITIONAL FLORALS
  # ═══════════════════════════════════════════
  {
    name: "Neroli Absolute", scent_family: :floral, note_type: :middle,
    description: "Richer, deeper, more honeyed than neroli essential oil",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "While neroli essential oil is bright and citrusy, the absolute is darker, richer, and more honeyed. Has a distinctive animalic, indolic quality alongside the orange blossom sweetness. More complex and floral than the distilled version.",
    characteristics: "honeyed, deep, animalic, orange-blossom, indolic, rich, dark",
    synonyms: "Orange Blossom Absolute",
    origin: "Citrus aurantium flowers, Tunisia, Morocco, Egypt",
    extraction_method: "Solvent extraction of fresh blossoms",
    blending_tip: "Use at 0.5–2% for a deep, honeyed orange blossom. Richer than neroli oil. Pairs with jasmine, sandalwood, and musks for solinote compositions.",
    abc_profile: { "floral" => 55, "citrus" => 25, "oriental" => 20 }
  },
  {
    name: "Karo Karounde", scent_family: :floral, note_type: :middle,
    description: "Tropical, jasmine-like, fruity, intensely sweet",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "A rare African flower (Carissa grandiflora) with a scent between jasmine and gardenia, with a distinctive fruity twist. Intensely sweet and tropical. The absolute is extremely rare and expensive. Adds a unique exotic florality.",
    characteristics: "tropical, jasmine-like, fruity, sweet, exotic, rare, lush",
    synonyms: "Carissa grandiflora, Natal Plum Flower",
    origin: "Carissa grandiflora, South Africa",
    extraction_method: "Solvent extraction or headspace recreation",
    blending_tip: "Use at 0.5–1% for an exotic tropical floral accent. Pairs with ylang-ylang, frangipani, and coconut.",
    abc_profile: { "floral" => 55, "gourmand" => 25, "oriental" => 20 }
  },
  {
    name: "Violet Absolute", scent_family: :floral, note_type: :middle,
    description: "True violet — powdery, sweet, with a green leafy facet",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "The absolute of Viola odorata. More complex and natural than ionones alone. Has both the powdery sweetness and the green, leafy character of real violets. Incredibly expensive and rare. The scent that Napoleon loved.",
    characteristics: "powdery, sweet, green, leafy, delicate, nostalgic, precious",
    synonyms: "Viola odorata, Parma Violet",
    origin: "Viola odorata, France, Egypt",
    extraction_method: "Solvent extraction of leaves and flowers",
    blending_tip: "Use at 0.5–2% for a true violet note. Richer than ionones. Pairs with iris, cedarwood, and musks.",
    abc_profile: { "floral" => 55, "green" => 25, "musk" => 20 }
  },

  # ═══════════════════════════════════════════
  # ADDITIONAL WOODS
  # ═══════════════════════════════════════════
  {
    name: "Oud Assam", scent_family: :woody, note_type: :base,
    description: "Wild, barnyard, animalic, complex Indian oud",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :powerful,
    olfactive_profile: "Oud from the Indian state of Assam. More animalic and barnyard-like than other ouds. Has a distinctive leathery, slightly fecal quality that mellows into a beautiful woody sweetness over time. The most challenging but most rewarding oud.",
    characteristics: "animalic, barnyard, leathery, complex, wild, woody, deep",
    synonyms: "Aquilaria malaccensis, Indian Agarwood",
    origin: "Aquilaria malaccensis, Assam, India",
    extraction_method: "Steam distillation or hydrodistillation of infected heartwood",
    blending_tip: "Use very sparingly at 0.05–0.5%. Overwhelms easily. Pairs with rose and saffron for the classic Middle Eastern combination.",
    abc_profile: { "woody" => 40, "oriental" => 35, "chypre" => 25 }
  },
  {
    name: "Oud Cambodi", scent_family: :woody, note_type: :base,
    description: "Sweet, fruity, honeyed, softer Cambodian oud",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :strong,
    olfactive_profile: "Oud from Cambodia is generally sweeter, fruitier, and more approachable than Indian oud. Has honeyed, almost caramelized facets. Considered the most 'beautiful' oud by many connoisseurs. Less challenging than Assam oud.",
    characteristics: "sweet, fruity, honeyed, caramelized, smooth, amber, approachable",
    synonyms: "Cambodian Agarwood, Aquilaria crassna",
    origin: "Aquilaria crassna, Cambodia",
    extraction_method: "Steam distillation or hydrodistillation",
    blending_tip: "Use at 0.1–1%. More versatile than Indian oud. Pairs with vanilla, amber, and rose for luxurious oriental compositions.",
    abc_profile: { "woody" => 45, "oriental" => 30, "gourmand" => 25 }
  },
  {
    name: "Palo Santo", scent_family: :woody, note_type: :base,
    description: "Sweet, resinous, mint-citrus woody with a spiritual quality",
    volatility: :low_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "Holy Wood from South America. Has a unique combination of sweet, resinous, minty, and citrusy facets unlike any other wood. Used in shamanic rituals. Smells like a blend of frankincense, cedar, and mint. Growing popularity in niche perfumery.",
    characteristics: "sweet, resinous, minty, citrusy, spiritual, holy, warm",
    synonyms: "Bursera graveolens, Holy Wood",
    origin: "Bursera graveolens, Peru, Ecuador",
    extraction_method: "Steam distillation of fallen, aged wood",
    blending_tip: "Use at 1–4% for a spiritual, minty-woody note. Pairs with frankincense, vetiver, and sage for contemplative compositions.",
    abc_profile: { "woody" => 45, "fresh" => 30, "amber" => 25 }
  },
  {
    name: "Hemlock Spruce", scent_family: :woody, note_type: :top,
    description: "Fresh, balsamic, coniferous with a medicinal quality",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Tsuga canadensis — the North American hemlock tree (not the poison plant). Has a uniquely balsamic, slightly medicinal quality among conifers. Sweeter and softer than pine with a distinctly North American forest character.",
    characteristics: "balsamic, coniferous, medicinal, sweet, forest, North American",
    synonyms: "Tsuga canadensis, Eastern Hemlock",
    origin: "Tsuga canadensis, eastern North America",
    extraction_method: "Steam distillation of needles and twigs",
    blending_tip: "Use at 2–5% for a balsamic forest top note. Pairs with fir balsam, birch, and moss for realistic forest compositions.",
    abc_profile: { "woody" => 40, "fresh" => 35, "green" => 25 }
  },

  # ═══════════════════════════════════════════
  # ADDITIONAL SPICES
  # ═══════════════════════════════════════════
  {
    name: "Galangal", scent_family: :spicy, note_type: :middle,
    description: "Sharp, ginger-like, camphoraceous with a medicinal warmth",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "A relative of ginger from Southeast Asia. Sharper and more camphoraceous than ginger with a distinctive medicinal quality. Has a green, slightly citrusy top note over a warm, spicy heart. Used in Thai cooking and traditional medicine.",
    characteristics: "sharp, camphoraceous, medicinal, ginger-like, warm, green, spicy",
    synonyms: "Alpinia galanga, Thai Ginger, Blue Ginger",
    origin: "Alpinia galanga, Thailand, Indonesia",
    extraction_method: "Steam distillation of rhizomes",
    blending_tip: "Use at 0.5–2% for a medicinal-spicy accent. Sharper than ginger. Pairs with lemongrass and spices for Asian-inspired compositions.",
    abc_profile: { "spicy" => 50, "fresh" => 25, "green" => 25 }
  },
  {
    name: "Juniper Berry", scent_family: :spicy, note_type: :top,
    description: "Fresh, piney, gin-like, peppery with a coniferous sparkle",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "The berry that gives gin its character. Fresh, piney, slightly peppery with a distinctive aromatic quality. More fruity and less turpentine-like than juniper wood. Has a sparkling, effervescent freshness that's both spicy and clean.",
    characteristics: "gin-like, piney, peppery, fresh, sparkling, aromatic, clean",
    synonyms: "Juniperus communis berries, Genièvre",
    origin: "Juniperus communis, Europe, North America",
    extraction_method: "Steam distillation of ripe berries",
    blending_tip: "Use at 1–4% for a gin-like sparkle. Pairs with citrus, vetiver, and woods for modern masculine compositions.",
    abc_profile: { "spicy" => 35, "fresh" => 35, "woody" => 30 }
  },
  {
    name: "Elemi Resin", scent_family: :spicy, note_type: :top,
    description: "Fresh, citrusy, peppery resin with a bright, piney sparkle",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "A tropical tree resin from the Philippines. Unusually fresh for a resin — has bright, citrusy, peppery top notes over a mild, piney-balsamic base. Bridges the gap between fresh and resinous. A secret top note in many fine fragrances.",
    characteristics: "citrusy, peppery, piney, bright, resinous, fresh, tropical",
    synonyms: "Canarium luzonicum, Manila Elemi",
    origin: "Canarium luzonicum, Philippines",
    extraction_method: "Steam distillation of oleoresin",
    blending_tip: "Use at 1–3% for a fresh, resinous top note. Pairs with frankincense and citrus. The 'fresh frankincense' of perfumery.",
    abc_profile: { "spicy" => 35, "citrus" => 35, "amber" => 30 }
  },

  # ═══════════════════════════════════════════
  # ADDITIONAL GOURMANDS
  # ═══════════════════════════════════════════
  {
    name: "Cacao Absolute", scent_family: :gourmand, note_type: :base,
    description: "Rich, bitter-sweet dark chocolate with roasted depth",
    volatility: :low_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "The absolute of roasted cacao beans. Much more complex than synthetic chocolate accords. Has a bitter, roasted, slightly smoky quality alongside the expected chocolate sweetness. The smell of a fine chocolate atelier.",
    characteristics: "chocolate, bitter, roasted, smoky, rich, dark, complex",
    synonyms: "Theobroma cacao, Dark Chocolate Absolute",
    origin: "Theobroma cacao beans, Côte d'Ivoire, Ghana, Ecuador",
    extraction_method: "Solvent extraction of roasted beans",
    blending_tip: "Use at 0.5–3% for a natural dark chocolate effect. Pairs with coffee, vanilla, and tonka bean for gourmand dark compositions.",
    abc_profile: { "gourmand" => 60, "oriental" => 25, "spicy" => 15 }
  },
  {
    name: "Tiramisu Accord", scent_family: :gourmand, note_type: :base,
    description: "Coffee, cocoa, mascarpone, ladyfingers, rum",
    volatility: :low_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A gourmand accord recreating the Italian dessert. Layers of coffee, cocoa, cream, sponge cake (biscuit), and a hint of rum. The ultimate comfort-food in fragrance form. Built from coffee, cacao, vanilla, and lactonic molecules.",
    characteristics: "coffee, cocoa, creamy, biscuit, rum, comforting, Italian",
    synonyms: "Coffee-Cocoa Accord",
    extraction_method: "Accord (blend)",
    blending_tip: "Build with coffee CO2 + cacao absolute + vanillin + delta-decalactone + rum ether. A popular accord in modern niche perfumery.",
    abc_profile: { "gourmand" => 70, "oriental" => 20, "spicy" => 10 }
  },
  {
    name: "Biscuit Accord", scent_family: :gourmand, note_type: :base,
    description: "Buttery, sweet, baked, shortbread-like warmth",
    volatility: :low_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "The warm smell of freshly-baked shortbread or sablé biscuits. Buttery, slightly caramelized, and comforting. Built from diacetyl (butter), maltol (baked sugar), vanillin, and coumarin. A key note in many modern gourmand fragrances.",
    characteristics: "buttery, baked, shortbread, caramelized, warm, comforting, doughy",
    synonyms: "Cookie Accord, Shortbread Note",
    extraction_method: "Accord (blend)",
    blending_tip: "Build with diacetyl + ethyl maltol + vanillin + coumarin. Pairs with vanilla and caramel for dessert-inspired compositions.",
    abc_profile: { "gourmand" => 75, "oriental" => 15, "amber" => 10 }
  },

  # ═══════════════════════════════════════════
  # ADDITIONAL GREEN / HERBAL
  # ═══════════════════════════════════════════
  {
    name: "Basil Grand Vert", scent_family: :green, note_type: :top,
    description: "Sweet, spicy-herbal with a fresh, green, anise quality",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :strong,
    olfactive_profile: "The Mediterranean culinary basil. Sweet, herbal, and slightly spicy with a distinctive anise-like quality. Greener and fresher than holy basil. Rich in linalool and methyl chavicol. Evokes Italian cuisine and herb gardens.",
    characteristics: "herbal, sweet, anise, green, fresh, Mediterranean, culinary",
    synonyms: "Ocimum basilicum, Sweet Basil, Basilic",
    origin: "Ocimum basilicum, France, Egypt, India",
    extraction_method: "Steam distillation of leaves",
    blending_tip: "Use at 1–3% for a green, herbal freshness. Pairs with bergamot, green tea, and fig for Mediterranean compositions.",
    abc_profile: { "green" => 45, "fresh" => 30, "spicy" => 25 }
  },
  {
    name: "Hyssop", scent_family: :green, note_type: :middle,
    description: "Warm, herbal, minty-camphoraceous with a honey facet",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A biblical herb with a warm, minty-camphoraceous character and a distinctive honey-like sweetness. More complex than mint with earthy and spicy undertones. Used in Chartreuse liqueur and traditional medicine.",
    characteristics: "herbal, minty, camphoraceous, honey, warm, earthy, biblical",
    synonyms: "Hyssopus officinalis",
    origin: "Hyssopus officinalis, France, Hungary, Mediterranean",
    extraction_method: "Steam distillation of flowering tops",
    blending_tip: "Use at 0.5–2% for a warm herbal accent. Pairs with lavender, sage, and thyme for herbal compositions.",
    abc_profile: { "green" => 40, "fresh" => 30, "spicy" => 30 }
  },
  {
    name: "Mate Absolute", scent_family: :green, note_type: :middle,
    description: "Smoky, tea-like, herbal green with a tobacco facet",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "The absolute of the South American yerba mate plant. Has a distinctive smoky, green, tea-like character with tobacco and hay facets. More rustic than tea — earthier and smokier. Evokes South American culture.",
    characteristics: "smoky, tea-like, green, tobacco, herbal, earthy, rustic",
    synonyms: "Yerba Mate, Ilex paraguariensis",
    origin: "Ilex paraguariensis, Argentina, Brazil, Paraguay",
    extraction_method: "Solvent extraction of leaves",
    blending_tip: "Use at 0.5–2% for a smoky green-tea effect. Pairs with tobacco, leather, and citrus for 'gaucho' compositions.",
    abc_profile: { "green" => 40, "chypre" => 30, "spicy" => 30 }
  },

  # ═══════════════════════════════════════════
  # ADDITIONAL CITRUS
  # ═══════════════════════════════════════════
  {
    name: "Citron (Cedrat)", scent_family: :citrus, note_type: :top,
    description: "Bright, zesty, candied lemon with a candied-peel sweetness",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "The original citrus fruit. Larger and less juicy than lemon, cedrat has a more candied, sweeter, and less sharp quality. The peel is incredibly aromatic. Essential in classic cologne compositions. More refined than common lemon.",
    characteristics: "bright, candied, zesty, sweet, refined, peel, aromatic",
    synonyms: "Citrus medica, Cédrat, Corsican Citron",
    origin: "Citrus medica, Corsica, Italy, Calabria",
    extraction_method: "Cold pressing of peel",
    blending_tip: "Use at 3–8% for a refined citrus top note. Sweeter than lemon. Pairs with neroli and petitgrain for classic Eau de Cologne.",
    abc_profile: { "citrus" => 65, "fresh" => 20, "green" => 15 }
  },
  {
    name: "Pomelo", scent_family: :citrus, note_type: :top,
    description: "Bright, bitter-sweet, juicy grapefruit-like with a floral twist",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Larger and more nuanced than grapefruit. Has a sweeter, less bitter character with a distinctive floral quality. The peel is intensely aromatic. Used in modern fresh fragrances for a juicy, luminous opening.",
    characteristics: "juicy, bitter-sweet, floral, bright, luminous, refreshing, tropical",
    synonyms: "Citrus maxima, Shaddock",
    origin: "Citrus maxima, Southeast Asia, China",
    extraction_method: "Cold pressing of peel",
    blending_tip: "Use at 2–6% for a juicy, modern citrus effect. Less bitter than grapefruit. Pairs with florals and tea for luminous compositions.",
    abc_profile: { "citrus" => 55, "fresh" => 25, "floral" => 20 }
  },

  # ═══════════════════════════════════════════
  # ADDITIONAL ORIENTAL
  # ═══════════════════════════════════════════
  {
    name: "Tolu Balsam Resin", scent_family: :oriental, note_type: :base,
    description: "Sweet, vanilla-cinnamon balsam with a warm, caramel quality",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A South American balsam with a warm, sweet, vanilla-cinnamon character. Softer and sweeter than Peru balsam. Has a distinctive caramel-like quality. Often used alongside benzoin and vanilla for rich oriental bases.",
    characteristics: "sweet, vanilla, cinnamon, caramel, warm, balsamic, soft",
    synonyms: "Myroxylon balsamum, Balsam of Tolu",
    origin: "Myroxylon balsamum, Colombia, Venezuela",
    extraction_method: "Tapping of oleoresin",
    blending_tip: "Use at 1–4% for a sweet, balsamic warmth. Softer than Peru balsam. Pairs with vanilla and benzoin for classic oriental bases.",
    abc_profile: { "oriental" => 50, "gourmand" => 30, "amber" => 20 }
  },
  {
    name: "Storax", scent_family: :oriental, note_type: :base,
    description: "Sweet, balsamic, slightly floral with a cinnamic-leather quality",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "The resin of the Liquidambar orientalis tree (Turkish sweetgum). Has a sweet, balsamic, cinnamic character with a distinctive floral and leathery quality. Different from American sweetgum — more complex and refined. Used in classic oriental and amber perfumery.",
    characteristics: "sweet, balsamic, cinnamic, leathery, floral, refined, classic",
    synonyms: "Liquidambar orientalis, Turkish Styrax, Levant Styrax",
    origin: "Liquidambar orientalis, Turkey, Syria",
    extraction_method: "Tapping and solvent extraction of balsam",
    blending_tip: "Use at 1–3% for a refined balsamic note. More complex than American liquidambar. Pairs with labdanum, benzoin, and rose for classic orientals.",
    abc_profile: { "oriental" => 50, "amber" => 30, "floral" => 20 }
  },
  {
    name: "Henna", scent_family: :oriental, note_type: :middle,
    description: "Earthy, spicy, dusty green with a distinctive woody-floral quality",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "The scent of henna flowers (not the dye). Has a unique earthy, slightly spicy, dusty quality with green and floral facets. Evokes Middle Eastern and South Asian weddings. A distinctive note used in Arabian and Indian perfumery traditions.",
    characteristics: "earthy, spicy, dusty, green, floral, exotic, ceremonial",
    synonyms: "Lawsonia inermis, Mehndi, Camphire",
    origin: "Lawsonia inermis, India, Egypt, North Africa",
    extraction_method: "Solvent extraction of flowers or CO2",
    blending_tip: "Use at 0.5–2% for an exotic, earthy note. Pairs with rose, saffron, and sandalwood for South Asian-inspired compositions.",
    abc_profile: { "oriental" => 40, "green" => 30, "spicy" => 30 }
  },

  # ═══════════════════════════════════════════
  # ADDITIONAL MUSKS
  # ═══════════════════════════════════════════
  {
    name: "Muscenone", scent_family: :musk, note_type: :base,
    description: "Clean, bright, powerful macrocyclic musk",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :strong,
    olfactive_profile: "One of the cleanest and most powerful macrocyclic musks. Has a bright, transparent, slightly aldehydic quality. Less sweet than Habanolide, less metallic than Helvetolide. Provides a clean, radiant base that lifts and projects the entire composition.",
    characteristics: "clean, bright, powerful, transparent, aldehydic, radiant, lifting",
    synonyms: "Firmenich, Cyclopentadecanone",
    origin: "Synthetic — Firmenich (CAS 541-91-3)",
    extraction_method: "Synthetic",
    blending_tip: "Use at 3–10% for a clean, powerful musk base. Pairs with aldehydes and white florals for radiant compositions.",
    abc_profile: { "musk" => 70, "fresh" => 20, "floral" => 10 }
  },
  {
    name: "Ambrettolide", scent_family: :musk, note_type: :base,
    description: "Natural-smelling, floral, slightly fruity macrocyclic musk",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "The musk lactone found in ambrette seed oil. Has the most natural-smelling musk character of all synthetics. Slightly floral, fruity, and warm. Often described as 'the scent of clean skin in sunlight.' Expensive but irreplaceable.",
    characteristics: "natural, floral, fruity, warm, skin-like, soft, precious",
    synonyms: "Ambrette Musk, Oxacycloheptadecan-2-one",
    origin: "Natural (in ambrette seed) and synthetic (CAS 123-69-3)",
    extraction_method: "Isolated from ambrette or synthetic",
    blending_tip: "Use at 2–5% for the most natural musk effect. The gold standard of musks. Pairs with everything — the universal musk enhancer.",
    abc_profile: { "musk" => 65, "floral" => 20, "fresh" => 15 }
  },

  # ═══════════════════════════════════════════
  # ADDITIONAL FRESH
  # ═══════════════════════════════════════════
  {
    name: "Aldehyde C-12 MNA", scent_family: :fresh, note_type: :top,
    description: "Metallic, waxy, clean with a soapy-floral quality",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :strong,
    olfactive_profile: "2-Methylundecanal — the archetypal 'soapy' aldehyde used in Chanel No. 5. Has a distinctive metallic, waxy, effervescent quality. Creates the 'sparkling' effect in aldehydic fragrances. The smell of luxury soap and classic feminine perfumery.",
    characteristics: "metallic, waxy, soapy, sparkling, clean, effervescent, classic",
    synonyms: "2-Methylundecanal, Aldehydic Note",
    origin: "Synthetic (CAS 110-41-8)",
    extraction_method: "Synthetic",
    blending_tip: "Use at 0.1–0.5%. Very powerful. The key to aldehydic florals like No. 5. Pairs with rose, jasmine, and musks for classic feminine compositions.",
    abc_profile: { "fresh" => 50, "floral" => 30, "musk" => 20 }
  },
  {
    name: "Petitgrain Bigarade", scent_family: :fresh, note_type: :top,
    description: "Green, woody-floral, bitter orange leaves and twigs",
    volatility: :high_volatility, longevity: :short_longevity, intensity: :moderate,
    olfactive_profile: "Distilled from the leaves and twigs of the bitter orange tree (same tree as neroli, but a completely different scent). Green, woody, bitter, and slightly floral. Has a distinctive intellectual, cerebral quality. A key component of Eau de Cologne.",
    characteristics: "green, woody, bitter, floral, cerebral, fresh, cologne-like",
    synonyms: "Citrus aurantium leaves, Petit Grain",
    origin: "Citrus aurantium, Paraguay, France, Egypt",
    extraction_method: "Steam distillation of leaves and twigs",
    blending_tip: "Use at 3–8% for a green, bitter-fresh top note. Essential in Eau de Cologne and fougère compositions. Pairs with neroli and bergamot.",
    abc_profile: { "fresh" => 40, "green" => 35, "citrus" => 25 }
  }
]
