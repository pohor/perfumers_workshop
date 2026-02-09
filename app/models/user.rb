class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :formulas, dependent: :destroy
  has_many :inventory_items, dependent: :destroy

  validates :username, presence: true, uniqueness: true, length: { minimum: 2, maximum: 50 }
end
