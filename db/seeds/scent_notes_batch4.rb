# Batch 4: Rare Naturals, Modern Synthetics, and Missing Classics
# ~20 new scent notes to expand the palette.

SCENT_NOTES_BATCH4 = [

  # ═══════════════════════════════════════════
  # RARE & EXOTIC NATURALS
  # ═══════════════════════════════════════════
  {
    name: "Blue Lotus", scent_family: :floral, note_type: :middle,
    description: "Ethereal, aquatic-floral with a solvent-like sweetness",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A sacred flower of ancient Egypt. The absolute is incredibly rare and expensive. Smells aquatic, floral, and sweet with a unique solvent-like or medicinal top note that fades into a hypnotic, waxy floral heart. Spiritual and narcotic.",
    characteristics: "aquatic, floral, ethereal, medicinal, sweet, narcotic, sacred",
    synonyms: "Nymphaea caerulea, Blue Water Lily",
    origin: "Nymphaea caerulea, Egypt, India, Thailand",
    extraction_method: "Solvent extraction of floating flowers",
    blending_tip: "Use at 0.5–2% for a mystical aquatic-floral effect. Pairs with frankincense, myrrh, and jasmine. The scent of the Nile.",
    abc_profile: { "floral" => 40, "aquatic" => 35, "oriental" => 25 }
  },
  {
    name: "Champaca", scent_family: :floral, note_type: :middle,
    description: "Rich, velvety, tea-like floral with orange flower nuances",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "A magnolia relative from India. The absolute is deep, rich, and velvety with facets of tea, hay, orange blossom, and apricot. Often compared to a mix of magnolia, ylang-ylang, and tea. Used in high-end luxury florals (e.g., J'adore).",
    characteristics: "rich, velvety, tea-like, fruity, orange-blossom, exotic, golden",
    synonyms: "Michelia champaca, Golden Champa",
    origin: "Michelia champaca, India",
    extraction_method: "Solvent extraction of flowers",
    blending_tip: "Use at 1–3% for a luxurious exotic floral heart. Pairs with sandalwood, tea notes, and orange blossom. Adds a 'golden' floral quality.",
    abc_profile: { "floral" => 50, "gourmand" => 25, "fresh" => 25 }
  },
  {
    name: "Frangipani", scent_family: :floral, note_type: :middle,
    description: "Creamy, solar, fruity-floral with a peach-apricot character",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "The scent of tropical paradise. Creamy, solar, and sweet with distinct peach and apricot facets. Smells like sun-warmed skin and tropical fruit. Less indolic than jasmine, more fruity and creamy. Often reconstructed as the natural yield is very low.",
    characteristics: "creamy, solar, fruity, peach, tropical, sweet, lush",
    synonyms: "Plumeria, Temple Tree",
    origin: "Plumeria spp., India, Southeast Asia, Caribbean",
    extraction_method: "Solvent extraction (rare) or recreation",
    blending_tip: "Use at 2–5% for a solar tropical effect. Pairs with coconut, vanilla, and ylang-ylang. The quintessential 'beach' floral.",
    abc_profile: { "floral" => 45, "gourmand" => 35, "oriental" => 20 }
  },
  {
    name: "Osmanthus", scent_family: :floral, note_type: :middle,
    description: "Apricot-leather floral with a milky, tea-like quality",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "A tiny flower with a massive scent. Smells distinctly of apricot jam and soft leather (suede). Has milky, tea-like, and woody nuances. One of the few florals that bridges the gap between fruity, floral, and leathery families.",
    characteristics: "apricot, leather, fruity, milky, tea-like, suede, jammy",
    synonyms: "Osmanthus fragrans, Sweet Olive",
    origin: "Osmanthus fragrans, China",
    extraction_method: "Solvent extraction of flowers",
    blending_tip: "Use at 1–4% for a fruity-leathery effect. Pairs with apricot, leather, suede, and tea notes. Essential in 'cuir' (leather) florals.",
    abc_profile: { "floral" => 40, "gourmand" => 30, "chypre" => 30 }
  },
  {
    name: "Saffron", scent_family: :spicy, note_type: :middle,
    description: "Leathery, metallic, spicy with a hay-like warmth",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "The most expensive spice in the world. Smells leathery, slightly metallic, and iodine-like with a warm, hay-like sweetness. Contains safranal. Essential in oud accords and modern leathery compositions. Adds a luxurious, golden warmth.",
    characteristics: "leathery, metallic, spicy, hay-like, iodine, warm, golden",
    synonyms: "Crocus sativus, Safranal",
    origin: "Crocus sativus stigmas, Iran, Spain, Kashmir",
    extraction_method: "Solvent extraction or CO2 extraction",
    blending_tip: "Use sparingly at 0.1–1%. Powerful and expensive. Pairs with oud, rose, and leather. The definition of 'luxury' in modern perfumery.",
    abc_profile: { "spicy" => 40, "chypre" => 40, "oriental" => 20 }
  },

  # ═══════════════════════════════════════════
  # MODERN SYNTHETICS & MISSING CLASSICS
  # ═══════════════════════════════════════════
  {
    name: "Cashmeran", scent_family: :musk, note_type: :base,
    description: "Complex musk-wood-spicy with a 'wet concrete' rain facet",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "A unique molecule that defies classification. Musky, woody, and spicy all at once. Has a distinctive 'wet concrete' or 'mineral' quality that evokes rain on asphalt. Also velvety and soft. 'The Blonde Wood' of perfumery.",
    characteristics: "musky, woody, spicy, wet-concrete, mineral, velvety, rain",
    synonyms: "Musk Indanone, IFF Captive (formerly)",
    origin: "Synthetic (CAS 33704-61-9)",
    extraction_method: "Synthetic",
    blending_tip: "Use at 2–10% for a modern, diffusive radiance. Bridges musk and wood. Essential in modern woody-amber scents (e.g., Alien, Molecule 05).",
    abc_profile: { "musk" => 40, "woody" => 40, "spicy" => 20 }
  },
  {
    name: "Ambroxan", scent_family: :amber, note_type: :base,
    description: "Dry, woody-amber, mineral with a sweet, skin-like warmth",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :strong,
    olfactive_profile: "The most famous ambergris substitute. Dry, woody, ambery, and slightly sweet. Has a mineral, crystalline quality and incredible radiance. Smells like warm, salty skin. The star of 'Molecule 02' and 'Baccarat Rouge 540'.",
    characteristics: "dry, woody, amber, mineral, skin-like, sweet, radiant",
    synonyms: "Ambrox, Ambroxide",
    origin: "Synthetic (from Clary Sage styling) (CAS 6790-58-5)",
    extraction_method: "Semi-synthetic from Sclareol",
    blending_tip: "Use at 1–10% (or up to 40% in modern niche). Provides incredible longevity and diffusion. Pairs with Iso E Super and Hedione for the 'modern transparency' accord.",
    abc_profile: { "amber" => 50, "woody" => 30, "musk" => 20 }
  },
  {
    name: "Iso E Super", scent_family: :woody, note_type: :base,
    description: "Velvety, amber-woody, transparent with a 'pheromone' effect",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "The legendary transparent wood. Smells cedar-like but abstract, velvety, and amber-y. Often described as having a 'pheromone' effect — disappearing and reappearing. Adds fullness, radiance, and velvet texture to any fragrance without changing its smell.",
    characteristics: "velvety, transparent, cedar-like, amber, warm, radiant, abstract",
    synonyms: "Tetramethyl acetyloctahydronaphthalenes, OTNE",
    origin: "Synthetic (CAS 54464-57-2)",
    extraction_method: "Synthetic",
    blending_tip: "Use at 5–40% (Molecule 01 is 100%). The 'MSG of perfumery' — makes everything smell better and last longer. Pairs with absolutely everything.",
    abc_profile: { "woody" => 60, "amber" => 30, "musk" => 10 }
  },
  {
    name: "Hedione", scent_family: :floral, note_type: :middle,
    description: "Transparent, lemon-jasmine fresh air with incredible radiance",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "The molecule that introduced 'transparency' to perfumery (Eau Sauvage). Smells like fresh air, lemon, and jasmine tea. Does not smell 'perfumey' but adds light, space, and lift to compositions. Enhances the diffusion of florals and citrus.",
    characteristics: "transparent, fresh, jasmine, lemony, airy, radiant, lifting",
    synonyms: "Methyl Dihydrojasmonate",
    origin: "Synthetic (CAS 24851-98-7)",
    extraction_method: "Synthetic",
    blending_tip: "Use at 5–30%. Adds volume and radiance. Essential in citrus, floral, and fresh fragrances. 'Polishes' rough edges of a blend.",
    abc_profile: { "floral" => 50, "fresh" => 30, "citrus" => 20 }
  },
  {
    name: "Calone", scent_family: :aquatic, note_type: :middle,
    description: "Intense sea-breeze, watermelon, marine, oyster-like",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :powerful,
    olfactive_profile: "The molecule that created the 'Aquatic' family in the 90s (L'Eau d'Issey, Acqua di Gio). Smells intensely of sea breeze, ozone, watermelon, and fresh oysters. Can be metallic and egg-like in high doses. The definition of 'marine'.",
    characteristics: "marine, fruity, watermelon, sea-breeze, ozone, metallic, oyster",
    synonyms: "Calone 1951, Watermelon Ketone",
    origin: "Synthetic (CAS 28940-11-6)",
    extraction_method: "Synthetic",
    blending_tip: "Use very sparingly at 0.1–1%. Defines the aquatic genre. Pairs with citrus, floral (lotus/lily), and ambroxan. Powerful and polarizing.",
    abc_profile: { "aquatic" => 80, "fresh" => 10, "gourmand" => 10 }
  },
  {
    name: "Evernyl", scent_family: :chypre, note_type: :base,
    description: "Clean, dry, warm oakmoss without the allergens",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "A synthetic replacement for oakmoss (specifically the atranol molecules). Smells dry, mossy, woody, and slightly sweet but cleaner and less complex than natural moss. The backbone of modern 'clean' chypres (like Baccarat Rouge 540).",
    characteristics: "mossy, dry, clean, warm, woody, sweet, earthy",
    synonyms: "Veramoss, Methyl Atrarate",
    origin: "Synthetic (CAS 4707-47-5)",
    extraction_method: "Synthetic",
    blending_tip: "Use at 1–5% for a modern chypre effect. Pairs with Ambroxan and Ethyl Maltol for the 'BR540' accord. Essential for IFRA-compliant mossy bases.",
    abc_profile: { "chypre" => 60, "woody" => 25, "oriental" => 15 }
  },
  {
    name: "Coumarin", scent_family: :fougere, note_type: :base,
    description: "Sweet, hay-like, almond, marzipan, tobacco",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "The primary component of Tonka Bean. Smells of new-mown hay, sweet almond, marzipan, and pipe tobacco. The molecule that defined the Fougère family (Fougère Royale, 1882) by combining with lavender and oakmoss. Warm and powdery.",
    characteristics: "hay, almost, marzipan, tobacco, sweet, powdery, warm",
    synonyms: "2H-chromen-2-one",
    origin: "Natural (in Tonka, Cinnamon, Lavender) and Synthetic (CAS 91-64-5)",
    extraction_method: "Synthetic or isolated from Tonka",
    blending_tip: "Use at 1–10%. The key to the Fougère accord (Lavender + Oakmoss + Coumarin). Pairs with vanilla, lavender, and tobacco.",
    abc_profile: { "fougere" => 50, "gourmand" => 30, "oriental" => 20 }
  },

  # ═══════════════════════════════════════════
  # SPECIFIC ORIGINS / VARIETALS
  # ═══════════════════════════════════════════
  {
    name: "Bulgarian Rose", scent_family: :floral, note_type: :middle,
    description: "Sweet, deep, honeyed, spicy rose",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :strong,
    olfactive_profile: "Rosa damascena from the Valley of Roses. distinct from other roses by its deep, honeyed, spicy, and warm character. Less citrusy than Centifolia. The classic 'red rose' scent. Rich in damascones.",
    characteristics: "honeyed, spicy, deep, warm, rich, damascone, red-rose",
    synonyms: "Rosa damascena, Rose Otto",
    origin: "Rosa damascena, Bulgaria",
    extraction_method: "Steam distillation (Otto) or Solvent extraction (Absolute)",
    blending_tip: "Use at 1–5%. The richest rose note. Pairs with oud, patchouli, and vanilla for oriental compositions.",
    abc_profile: { "floral" => 60, "oriental" => 25, "spicy" => 15 }
  },
  {
    name: "Rose de Mai", scent_family: :floral, note_type: :middle,
    description: "Fresh, crystalline, honeyed, citrusy rose",
    volatility: :medium_volatility, longevity: :medium_longevity, intensity: :moderate,
    olfactive_profile: "Rosa centifolia from Grasse, France. Lighter, fresher, and more crystalline than Bulgarian rose. Has distinct honey and citrus properties. Extremely expensive and rare. The heart of Chanel No. 5.",
    characteristics: "fresh, citrusy, crystalline, honeyed, delicate, elegant, grassy",
    synonyms: "Rosa centifolia, Cabbage Rose, Grasse Rose",
    origin: "Rosa centifolia, France (Grasse)",
    extraction_method: "Solvent extraction (Absolute)",
    blending_tip: "Use at 0.5–2%. Adds sheer elegance and brightness. Pairs with jasmine and iris. Less spicy than Damask rose.",
    abc_profile: { "floral" => 65, "fresh" => 20, "green" => 15 }
  },
  {
    name: "Mysore Sandalwood", scent_family: :woody, note_type: :base,
    description: "The reference sandalwood: creamy, milky, buttery, infinite",
    volatility: :low_volatility, longevity: :very_long_longevity, intensity: :moderate,
    olfactive_profile: "The legendary sandalwood from Mysore, India (Santalum album). Now strictly protected and rare. Characterized by an incredibly smooth, creamy, milky, buttery top note that persists for days. Lacks the harsh/dry notes of Australian sandalwood.",
    characteristics: "creamy, milky, buttery, smooth, rich, spiritual, rare",
    synonyms: "Santalum album, East Indian Sandalwood",
    origin: "Santalum album, India (Karnataka)",
    extraction_method: "Steam distillation of heartwood",
    blending_tip: "Use sparingly (due to cost/ethics). Replaced by Javanol/Polysantol in commercial perfumery. The ultimate spiritual wood.",
    abc_profile: { "woody" => 60, "oriental" => 20, "musk" => 20 }
  },
  {
    name: "Australian Sandalwood", scent_family: :woody, note_type: :base,
    description: "Dry, woody, earthy, authentic sandalwood",
    volatility: :low_volatility, longevity: :long_longevity, intensity: :moderate,
    olfactive_profile: "Santalum spicatum from Australia. Different from Mysore — drier, earthier, and more raw. Has a unique green/resinous top note. Sustainable and widely used as the natural alternative to Mysore. A beautiful oil in its own right.",
    characteristics: "dry, earthy, green, woody, raw, sustainable, resinous",
    synonyms: "Santalum spicatum",
    origin: "Santalum spicatum, Western Australia",
    extraction_method: "Steam distillation of wood",
    blending_tip: "Use at 2–10%. Good base fixative. Less creamy than Mysore, so pair with cedar or vanilla to soften edges.",
    abc_profile: { "woody" => 65, "green" => 20, "chypre" => 15 }
  }
]
