class User < ApplicationRecord
  has_many :homes, foreign_key: :owner_id
end
