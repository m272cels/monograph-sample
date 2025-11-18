class Staff < ApplicationRecord
  has_many :assignments, dependent: :destroy
  has_many :projects, through: :assignments

  validates :name, presence: true, uniqueness: true
  validates :rate, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
