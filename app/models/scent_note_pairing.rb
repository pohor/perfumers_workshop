class ScentNotePairing < ApplicationRecord
  belongs_to :scent_note
  belongs_to :paired_note, class_name: "ScentNote"

  enum :harmony_type, { complementary: 0, contrasting: 1, bridging: 2, enhancing: 3 }

  validates :paired_note_id, uniqueness: { scope: :scent_note_id }
  validate :not_self_pairing

  private

  def not_self_pairing
    errors.add(:paired_note_id, "cannot pair a note with itself") if scent_note_id == paired_note_id
  end
end
