class Post < ApplicationRecord
  belongs_to :user, optional: true
  has_one_attached :image

  validates :title, presence: true, length: { maximum: 20 }
  validates :content, length: { maximum: 200 }
end