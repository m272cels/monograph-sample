class Project < ApplicationRecord
  has_many :assignments, dependent: :destroy
  has_many :staffs, through: :assignments

  validates :name, presence: true, uniqueness: true
  validates :budget, presence: true, numericality: { greater_than_or_equal_to: 0 }

  def total_expenses
    assignments.sum(&:expense)
  end

  def over_budget?
    total_expenses > budget
  end
end
