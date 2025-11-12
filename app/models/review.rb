class Review < ApplicationRecord
  belongs_to :author, class_name: "User"
  belongs_to :home

  validates :title, presence: true
  validates :stars, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 5 }
  validates :description, presence: true
  validates :author_id, uniqueness: { scope: :home_id, message: "has already reviewed this home. You can only write one review per home." }
  validate :author_cannot_be_owner

  private

  def author_cannot_be_owner
    if author_id.present? && home&.owner_id == author_id
      errors.add(:base, "You cannot review your own home.")
    end
  end
end
