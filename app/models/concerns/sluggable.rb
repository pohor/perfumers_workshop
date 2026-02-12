module Sluggable
  extend ActiveSupport::Concern

  included do
    before_validation :generate_slug, if: -> { name.present? && (slug.blank? || name_changed?) }
    validates :slug, presence: true, uniqueness: true
  end

  def to_param
    slug
  end

  private

  def generate_slug
    base_slug = name.parameterize
    candidate = base_slug
    counter = 2

    while self.class.where.not(id: id).exists?(slug: candidate)
      candidate = "#{base_slug}-#{counter}"
      counter += 1
    end

    self.slug = candidate
  end
end
