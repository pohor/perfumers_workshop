# IFRA 49th Amendment - Common perfumery ingredients
# Categories: 1-11 (see IfraIngredient::CATEGORIES)
# Restriction types: :prohibition, :restriction, :specification, :no_restriction
#
# Note: These values are representative based on publicly available IFRA standards.
# Always verify against the official IFRA standards for production use.

IFRA_DATA = [
  {
    name: "Linalool", cas_number: "78-70-6", amendment: "49th",
    notes: "Naturally occurring in many essential oils (lavender, bergamot, rosewood)",
    limits: {
      1 => { type: :restriction, max: 2.5 },
      2 => { type: :restriction, max: 1.0 },
      3 => { type: :restriction, max: 5.0 },
      4 => { type: :restriction, max: 20.0 },
      5 => { type: :restriction, max: 10.0 },
      6 => { type: :restriction, max: 2.5 },
      7 => { type: :restriction, max: 1.0 },
      8 => { type: :restriction, max: 5.0 },
      9 => { type: :restriction, max: 20.0 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Limonene", cas_number: "5989-27-5", amendment: "49th",
    notes: "Major component of citrus oils",
    limits: {
      1 => { type: :restriction, max: 3.3 },
      2 => { type: :restriction, max: 3.3 },
      3 => { type: :restriction, max: 10.0 },
      4 => { type: :restriction, max: 26.3 },
      5 => { type: :restriction, max: 13.2 },
      6 => { type: :restriction, max: 3.3 },
      7 => { type: :restriction, max: 1.3 },
      8 => { type: :restriction, max: 6.6 },
      9 => { type: :restriction, max: 26.3 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Coumarin", cas_number: "91-64-5", amendment: "49th",
    notes: "Found in tonka bean; hay-like scent. Sensitizer.",
    limits: {
      1 => { type: :restriction, max: 0.02 },
      2 => { type: :restriction, max: 0.1 },
      3 => { type: :restriction, max: 0.6 },
      4 => { type: :restriction, max: 2.0 },
      5 => { type: :restriction, max: 1.2 },
      6 => { type: :restriction, max: 0.02 },
      7 => { type: :restriction, max: 0.02 },
      8 => { type: :restriction, max: 0.6 },
      9 => { type: :restriction, max: 2.0 },
      10 => { type: :restriction, max: 2.0 },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Citral", cas_number: "5392-40-5", amendment: "49th",
    notes: "Found in lemongrass and lemon myrtle oils. Sensitizer.",
    limits: {
      1 => { type: :restriction, max: 0.06 },
      2 => { type: :restriction, max: 0.06 },
      3 => { type: :restriction, max: 0.2 },
      4 => { type: :restriction, max: 0.6 },
      5 => { type: :restriction, max: 0.3 },
      6 => { type: :restriction, max: 0.06 },
      7 => { type: :restriction, max: 0.02 },
      8 => { type: :restriction, max: 0.1 },
      9 => { type: :restriction, max: 0.6 },
      10 => { type: :restriction, max: 1.0 },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Eugenol", cas_number: "97-53-0", amendment: "49th",
    notes: "Major component of clove oil. Sensitizer.",
    limits: {
      1 => { type: :restriction, max: 0.06 },
      2 => { type: :restriction, max: 0.06 },
      3 => { type: :restriction, max: 0.2 },
      4 => { type: :restriction, max: 0.5 },
      5 => { type: :restriction, max: 0.2 },
      6 => { type: :restriction, max: 0.06 },
      7 => { type: :restriction, max: 0.02 },
      8 => { type: :restriction, max: 0.1 },
      9 => { type: :restriction, max: 0.5 },
      10 => { type: :restriction, max: 0.5 },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Geraniol", cas_number: "106-24-1", amendment: "49th",
    notes: "Rose-like scent; found in rose, citronella, palmarosa oils",
    limits: {
      1 => { type: :restriction, max: 0.5 },
      2 => { type: :restriction, max: 0.5 },
      3 => { type: :restriction, max: 1.7 },
      4 => { type: :restriction, max: 5.3 },
      5 => { type: :restriction, max: 2.7 },
      6 => { type: :restriction, max: 0.5 },
      7 => { type: :restriction, max: 0.2 },
      8 => { type: :restriction, max: 1.1 },
      9 => { type: :restriction, max: 5.3 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Cinnamaldehyde", cas_number: "104-55-2", amendment: "49th",
    notes: "Cinnamon aldehyde. Strong sensitizer.",
    limits: {
      1 => { type: :restriction, max: 0.01 },
      2 => { type: :restriction, max: 0.01 },
      3 => { type: :restriction, max: 0.05 },
      4 => { type: :restriction, max: 0.2 },
      5 => { type: :restriction, max: 0.07 },
      6 => { type: :restriction, max: 0.01 },
      7 => { type: :restriction, max: 0.01 },
      8 => { type: :restriction, max: 0.03 },
      9 => { type: :restriction, max: 0.2 },
      10 => { type: :restriction, max: 0.2 },
      11 => { type: :restriction, max: 0.5 }
    }
  },
  {
    name: "Hydroxycitronellal", cas_number: "107-75-5", amendment: "49th",
    notes: "Lily-of-the-valley type scent. Sensitizer.",
    limits: {
      1 => { type: :restriction, max: 0.1 },
      2 => { type: :restriction, max: 0.1 },
      3 => { type: :restriction, max: 0.5 },
      4 => { type: :restriction, max: 1.0 },
      5 => { type: :restriction, max: 0.5 },
      6 => { type: :restriction, max: 0.1 },
      7 => { type: :restriction, max: 0.04 },
      8 => { type: :restriction, max: 0.2 },
      9 => { type: :restriction, max: 1.0 },
      10 => { type: :restriction, max: 1.0 },
      11 => { type: :restriction, max: 2.0 }
    }
  },
  {
    name: "Isoeugenol", cas_number: "97-54-1", amendment: "49th",
    notes: "Clove-like; strong sensitizer",
    limits: {
      1 => { type: :restriction, max: 0.002 },
      2 => { type: :restriction, max: 0.01 },
      3 => { type: :restriction, max: 0.02 },
      4 => { type: :restriction, max: 0.02 },
      5 => { type: :restriction, max: 0.02 },
      6 => { type: :restriction, max: 0.002 },
      7 => { type: :restriction, max: 0.002 },
      8 => { type: :restriction, max: 0.01 },
      9 => { type: :restriction, max: 0.02 },
      10 => { type: :restriction, max: 0.02 },
      11 => { type: :restriction, max: 0.1 }
    }
  },
  {
    name: "Benzyl Alcohol", cas_number: "100-51-6", amendment: "49th",
    notes: "Found in jasmine, ylang ylang. Weak sensitizer.",
    limits: {
      1 => { type: :restriction, max: 1.0 },
      2 => { type: :restriction, max: 1.0 },
      3 => { type: :restriction, max: 3.0 },
      4 => { type: :restriction, max: 10.0 },
      5 => { type: :restriction, max: 5.0 },
      6 => { type: :restriction, max: 1.0 },
      7 => { type: :restriction, max: 0.4 },
      8 => { type: :restriction, max: 2.0 },
      9 => { type: :restriction, max: 10.0 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Benzyl Benzoate", cas_number: "120-51-4", amendment: "49th",
    notes: "Found in balsams, jasmine. Fixative.",
    limits: {
      1 => { type: :restriction, max: 1.0 },
      2 => { type: :restriction, max: 1.0 },
      3 => { type: :restriction, max: 3.0 },
      4 => { type: :restriction, max: 10.0 },
      5 => { type: :restriction, max: 5.0 },
      6 => { type: :restriction, max: 1.0 },
      7 => { type: :restriction, max: 0.4 },
      8 => { type: :restriction, max: 2.0 },
      9 => { type: :restriction, max: 10.0 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Benzyl Salicylate", cas_number: "118-58-1", amendment: "49th",
    notes: "Sweet, balsamic, floral. Common in fine fragrance.",
    limits: {
      1 => { type: :restriction, max: 0.2 },
      2 => { type: :restriction, max: 0.2 },
      3 => { type: :restriction, max: 0.6 },
      4 => { type: :restriction, max: 2.0 },
      5 => { type: :restriction, max: 1.0 },
      6 => { type: :restriction, max: 0.2 },
      7 => { type: :restriction, max: 0.08 },
      8 => { type: :restriction, max: 0.4 },
      9 => { type: :restriction, max: 2.0 },
      10 => { type: :restriction, max: 2.0 },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Cinnamal", cas_number: "14371-10-9", amendment: "49th",
    notes: "Also known as cinnamaldehyde (natural form). Allergen.",
    limits: {
      1 => { type: :restriction, max: 0.01 },
      2 => { type: :restriction, max: 0.01 },
      3 => { type: :restriction, max: 0.05 },
      4 => { type: :restriction, max: 0.2 },
      5 => { type: :restriction, max: 0.07 },
      6 => { type: :restriction, max: 0.01 },
      7 => { type: :restriction, max: 0.01 },
      8 => { type: :restriction, max: 0.03 },
      9 => { type: :restriction, max: 0.2 },
      10 => { type: :restriction, max: 0.2 },
      11 => { type: :restriction, max: 0.5 }
    }
  },
  {
    name: "Citronellol", cas_number: "106-22-9", amendment: "49th",
    notes: "Rose-like scent. Found in geranium and rose oils.",
    limits: {
      1 => { type: :restriction, max: 1.8 },
      2 => { type: :restriction, max: 1.8 },
      3 => { type: :restriction, max: 5.5 },
      4 => { type: :restriction, max: 17.5 },
      5 => { type: :restriction, max: 8.8 },
      6 => { type: :restriction, max: 1.8 },
      7 => { type: :restriction, max: 0.7 },
      8 => { type: :restriction, max: 3.5 },
      9 => { type: :restriction, max: 17.5 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Farnesol", cas_number: "4602-84-0", amendment: "49th",
    notes: "Found in many essential oils. Lily, muguet character.",
    limits: {
      1 => { type: :restriction, max: 0.6 },
      2 => { type: :restriction, max: 0.6 },
      3 => { type: :restriction, max: 1.9 },
      4 => { type: :restriction, max: 5.9 },
      5 => { type: :restriction, max: 3.0 },
      6 => { type: :restriction, max: 0.6 },
      7 => { type: :restriction, max: 0.24 },
      8 => { type: :restriction, max: 1.2 },
      9 => { type: :restriction, max: 5.9 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Methyl Salicylate", cas_number: "119-36-8", amendment: "49th",
    notes: "Wintergreen character. Found in birch oil.",
    limits: {
      1 => { type: :restriction, max: 0.02 },
      2 => { type: :restriction, max: 0.35 },
      3 => { type: :restriction, max: 0.6 },
      4 => { type: :restriction, max: 0.6 },
      5 => { type: :restriction, max: 0.6 },
      6 => { type: :prohibition, max: nil },
      7 => { type: :restriction, max: 0.02 },
      8 => { type: :restriction, max: 0.6 },
      9 => { type: :restriction, max: 0.6 },
      10 => { type: :restriction, max: 0.6 },
      11 => { type: :restriction, max: 0.6 }
    }
  },
  {
    name: "Oakmoss Extract", cas_number: "9000-50-4", amendment: "49th",
    notes: "Evernia prunastri. Key chypre ingredient. Strong sensitizer.",
    limits: {
      1 => { type: :restriction, max: 0.01 },
      2 => { type: :restriction, max: 0.01 },
      3 => { type: :restriction, max: 0.01 },
      4 => { type: :restriction, max: 0.1 },
      5 => { type: :restriction, max: 0.1 },
      6 => { type: :prohibition, max: nil },
      7 => { type: :restriction, max: 0.01 },
      8 => { type: :restriction, max: 0.01 },
      9 => { type: :restriction, max: 0.1 },
      10 => { type: :restriction, max: 0.1 },
      11 => { type: :restriction, max: 0.1 }
    }
  },
  {
    name: "Treemoss Extract", cas_number: "90028-67-4", amendment: "49th",
    notes: "Evernia furfuracea. Similar restrictions to oakmoss.",
    limits: {
      1 => { type: :restriction, max: 0.01 },
      2 => { type: :restriction, max: 0.01 },
      3 => { type: :restriction, max: 0.01 },
      4 => { type: :restriction, max: 0.1 },
      5 => { type: :restriction, max: 0.1 },
      6 => { type: :prohibition, max: nil },
      7 => { type: :restriction, max: 0.01 },
      8 => { type: :restriction, max: 0.01 },
      9 => { type: :restriction, max: 0.1 },
      10 => { type: :restriction, max: 0.1 },
      11 => { type: :restriction, max: 0.1 }
    }
  },
  {
    name: "Alpha-Isomethyl Ionone", cas_number: "127-51-5", amendment: "49th",
    notes: "Violet, powdery, woody ionone.",
    limits: {
      1 => { type: :restriction, max: 0.7 },
      2 => { type: :restriction, max: 0.7 },
      3 => { type: :restriction, max: 2.3 },
      4 => { type: :restriction, max: 7.1 },
      5 => { type: :restriction, max: 3.5 },
      6 => { type: :restriction, max: 0.7 },
      7 => { type: :restriction, max: 0.28 },
      8 => { type: :restriction, max: 1.4 },
      9 => { type: :restriction, max: 7.1 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Amyl Cinnamal", cas_number: "122-40-7", amendment: "49th",
    notes: "Jasmine-like floral aldehyde.",
    limits: {
      1 => { type: :restriction, max: 0.08 },
      2 => { type: :restriction, max: 0.08 },
      3 => { type: :restriction, max: 0.3 },
      4 => { type: :restriction, max: 0.9 },
      5 => { type: :restriction, max: 0.4 },
      6 => { type: :restriction, max: 0.08 },
      7 => { type: :restriction, max: 0.03 },
      8 => { type: :restriction, max: 0.2 },
      9 => { type: :restriction, max: 0.9 },
      10 => { type: :restriction, max: 0.9 },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Hexyl Cinnamal", cas_number: "101-86-0", amendment: "49th",
    notes: "Jasmine, floral, green aldehyde. Very common in fragrance.",
    limits: {
      1 => { type: :restriction, max: 0.5 },
      2 => { type: :restriction, max: 0.5 },
      3 => { type: :restriction, max: 1.5 },
      4 => { type: :restriction, max: 5.0 },
      5 => { type: :restriction, max: 2.5 },
      6 => { type: :restriction, max: 0.5 },
      7 => { type: :restriction, max: 0.2 },
      8 => { type: :restriction, max: 1.0 },
      9 => { type: :restriction, max: 5.0 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Lilial", cas_number: "80-54-6", amendment: "49th",
    notes: "Butylphenyl methylpropanal. Lily, muguet character. Being phased out (banned in EU from 2022).",
    limits: {
      1 => { type: :prohibition, max: nil },
      2 => { type: :prohibition, max: nil },
      3 => { type: :prohibition, max: nil },
      4 => { type: :prohibition, max: nil },
      5 => { type: :prohibition, max: nil },
      6 => { type: :prohibition, max: nil },
      7 => { type: :prohibition, max: nil },
      8 => { type: :prohibition, max: nil },
      9 => { type: :prohibition, max: nil },
      10 => { type: :prohibition, max: nil },
      11 => { type: :prohibition, max: nil }
    }
  },
  {
    name: "Musk Xylene", cas_number: "81-15-2", amendment: "49th",
    notes: "Nitro musk. Environmental persistence concerns.",
    limits: {
      1 => { type: :prohibition, max: nil },
      2 => { type: :prohibition, max: nil },
      3 => { type: :restriction, max: 0.03 },
      4 => { type: :restriction, max: 0.03 },
      5 => { type: :restriction, max: 0.03 },
      6 => { type: :prohibition, max: nil },
      7 => { type: :prohibition, max: nil },
      8 => { type: :restriction, max: 0.03 },
      9 => { type: :restriction, max: 0.03 },
      10 => { type: :restriction, max: 1.0 },
      11 => { type: :restriction, max: 1.0 }
    }
  },
  {
    name: "Musk Ketone", cas_number: "81-14-1", amendment: "49th",
    notes: "Nitro musk. Sweet, powdery musk.",
    limits: {
      1 => { type: :restriction, max: 0.3 },
      2 => { type: :restriction, max: 0.56 },
      3 => { type: :restriction, max: 1.4 },
      4 => { type: :restriction, max: 1.4 },
      5 => { type: :restriction, max: 1.4 },
      6 => { type: :prohibition, max: nil },
      7 => { type: :restriction, max: 0.12 },
      8 => { type: :restriction, max: 1.4 },
      9 => { type: :restriction, max: 1.4 },
      10 => { type: :restriction, max: 1.4 },
      11 => { type: :restriction, max: 1.4 }
    }
  },
  {
    name: "Galaxolide", cas_number: "1222-05-5", amendment: "49th",
    notes: "HHCB. Clean, sweet musk. Most used musk worldwide.",
    limits: {
      1 => { type: :restriction, max: 1.5 },
      2 => { type: :restriction, max: 4.0 },
      3 => { type: :restriction, max: 8.0 },
      4 => { type: :restriction, max: 15.0 },
      5 => { type: :restriction, max: 8.0 },
      6 => { type: :restriction, max: 1.5 },
      7 => { type: :restriction, max: 0.6 },
      8 => { type: :restriction, max: 4.0 },
      9 => { type: :restriction, max: 15.0 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Tonalide", cas_number: "21145-77-7", amendment: "49th",
    notes: "AHTN. Polycyclic musk. Sweet, warm, musky.",
    limits: {
      1 => { type: :restriction, max: 0.5 },
      2 => { type: :restriction, max: 1.5 },
      3 => { type: :restriction, max: 3.0 },
      4 => { type: :restriction, max: 8.0 },
      5 => { type: :restriction, max: 3.0 },
      6 => { type: :restriction, max: 0.5 },
      7 => { type: :restriction, max: 0.2 },
      8 => { type: :restriction, max: 1.5 },
      9 => { type: :restriction, max: 8.0 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Lyral", cas_number: "31906-04-4", amendment: "49th",
    notes: "Hydroxyisohexyl 3-cyclohexene carboxaldehyde. Banned in EU 2022.",
    limits: {
      1 => { type: :prohibition, max: nil },
      2 => { type: :prohibition, max: nil },
      3 => { type: :prohibition, max: nil },
      4 => { type: :prohibition, max: nil },
      5 => { type: :prohibition, max: nil },
      6 => { type: :prohibition, max: nil },
      7 => { type: :prohibition, max: nil },
      8 => { type: :prohibition, max: nil },
      9 => { type: :prohibition, max: nil },
      10 => { type: :prohibition, max: nil },
      11 => { type: :prohibition, max: nil }
    }
  },
  {
    name: "Benzyl Cinnamate", cas_number: "103-41-3", amendment: "49th",
    notes: "Sweet, balsamic. Found in Peru and Tolu balsams.",
    limits: {
      1 => { type: :restriction, max: 0.5 },
      2 => { type: :restriction, max: 0.5 },
      3 => { type: :restriction, max: 1.5 },
      4 => { type: :restriction, max: 5.0 },
      5 => { type: :restriction, max: 2.5 },
      6 => { type: :restriction, max: 0.5 },
      7 => { type: :restriction, max: 0.2 },
      8 => { type: :restriction, max: 1.0 },
      9 => { type: :restriction, max: 5.0 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Anise Alcohol", cas_number: "105-13-5", amendment: "49th",
    notes: "Anise, floral character.",
    limits: {
      1 => { type: :restriction, max: 0.3 },
      2 => { type: :restriction, max: 0.3 },
      3 => { type: :restriction, max: 0.8 },
      4 => { type: :restriction, max: 2.7 },
      5 => { type: :restriction, max: 1.3 },
      6 => { type: :restriction, max: 0.3 },
      7 => { type: :restriction, max: 0.1 },
      8 => { type: :restriction, max: 0.5 },
      9 => { type: :restriction, max: 2.7 },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Vanillin", cas_number: "121-33-5", amendment: "49th",
    notes: "Vanilla character. Very widely used.",
    limits: {
      1 => { type: :no_restriction, max: nil },
      2 => { type: :no_restriction, max: nil },
      3 => { type: :no_restriction, max: nil },
      4 => { type: :no_restriction, max: nil },
      5 => { type: :no_restriction, max: nil },
      6 => { type: :no_restriction, max: nil },
      7 => { type: :no_restriction, max: nil },
      8 => { type: :no_restriction, max: nil },
      9 => { type: :no_restriction, max: nil },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Ethyl Vanillin", cas_number: "121-32-4", amendment: "49th",
    notes: "Stronger vanilla character than vanillin.",
    limits: {
      1 => { type: :no_restriction, max: nil },
      2 => { type: :no_restriction, max: nil },
      3 => { type: :no_restriction, max: nil },
      4 => { type: :no_restriction, max: nil },
      5 => { type: :no_restriction, max: nil },
      6 => { type: :no_restriction, max: nil },
      7 => { type: :no_restriction, max: nil },
      8 => { type: :no_restriction, max: nil },
      9 => { type: :no_restriction, max: nil },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "Hedione", cas_number: "24851-98-7", amendment: "49th",
    notes: "Methyl dihydrojasmonate. Jasmine, fresh, transparent. Extremely common.",
    limits: {
      1 => { type: :no_restriction, max: nil },
      2 => { type: :no_restriction, max: nil },
      3 => { type: :no_restriction, max: nil },
      4 => { type: :no_restriction, max: nil },
      5 => { type: :no_restriction, max: nil },
      6 => { type: :no_restriction, max: nil },
      7 => { type: :no_restriction, max: nil },
      8 => { type: :no_restriction, max: nil },
      9 => { type: :no_restriction, max: nil },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
  {
    name: "ISO E Super", cas_number: "54464-57-2", amendment: "49th",
    notes: "Woody, amber, slightly cedary. One of the most used aroma chemicals.",
    limits: {
      1 => { type: :restriction, max: 5.5 },
      2 => { type: :restriction, max: 5.5 },
      3 => { type: :restriction, max: 16.5 },
      4 => { type: :no_restriction, max: nil },
      5 => { type: :restriction, max: 27.5 },
      6 => { type: :restriction, max: 5.5 },
      7 => { type: :restriction, max: 2.2 },
      8 => { type: :restriction, max: 11.0 },
      9 => { type: :no_restriction, max: nil },
      10 => { type: :no_restriction, max: nil },
      11 => { type: :no_restriction, max: nil }
    }
  },
]
