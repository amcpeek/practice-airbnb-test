class Home < ApplicationRecord
  belongs_to :owner, class_name: "User"
  has_many :reviews, dependent: :destroy

  enum :home_type, {
      apartment: 0,
      house: 1,
      cabin: 2,
      villa: 3,
      condo: 4,
      townhouse: 5,
      cottage: 6,
      bungalow: 7,
      loft: 8,
      houseboat: 9
    }

  def average_rating
    reviews.average(:stars)&.round(2) || 0
  end

  def review_count
    reviews.count
  end
end
