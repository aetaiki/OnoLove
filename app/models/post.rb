class Post < ApplicationRecord
  belongs_to :user
  has_many :userlikes, dependent: :destroy
  has_many :userliked_users, through: :userlikes, source: :user
  has_one_attached :image
end
