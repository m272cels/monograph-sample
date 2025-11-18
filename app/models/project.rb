class Project < ApplicationRecord
  has_many :assignments, dependent: :destroy
  has_many :staffs, through: :assignments

  def total_expenses
    assignments.sum(&:expense)
  end

  def over_budget?
    total_expenses > budget
  end
end
