class ScentNote < ApplicationRecord
  enum :scent_family, {
    floral: 0, oriental: 1, woody: 2, fresh: 3,
    citrus: 4, fougere: 5, chypre: 6, gourmand: 7,
    aquatic: 8, green: 9, spicy: 10, musk: 11, amber: 12
  }

  enum :note_type, { top: 0, middle: 1, base: 2 }
  enum :volatility, { low_volatility: 0, medium_volatility: 1, high_volatility: 2 }, prefix: true
  enum :longevity, { short_longevity: 0, medium_longevity: 1, long_longevity: 2, very_long_longevity: 3 }, prefix: true
  enum :intensity, { soft: 0, moderate: 1, strong: 2, powerful: 3 }

  has_many :ingredient_scent_notes, dependent: :destroy
  has_many :ingredients, through: :ingredient_scent_notes
  has_many :scent_note_pairings, dependent: :destroy
  has_many :paired_notes, through: :scent_note_pairings, source: :paired_note
  has_many :reverse_pairings, class_name: "ScentNotePairing", foreign_key: :paired_note_id, dependent: :destroy

  validates :name, presence: true, uniqueness: true
  validates :scent_family, presence: true
  validates :note_type, presence: true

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
end
