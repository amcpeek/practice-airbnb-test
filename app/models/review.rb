class Review < ApplicationRecord
  belongs_to :author, class_name: "User"
  belongs_to :home

  validates :title, presence: true
  validates :stars, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 5 }
  validates :description, presence: true
end
