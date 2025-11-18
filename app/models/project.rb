class Project < ApplicationRecord
  has_many :assignments, dependent: :destroy
  has_many :staffs, through: :assignments
end
