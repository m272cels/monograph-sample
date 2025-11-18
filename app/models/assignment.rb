class Assignment < ApplicationRecord
  belongs_to :project
  belongs_to :staff

  def expense
    hours * staff.rate
  end
end
