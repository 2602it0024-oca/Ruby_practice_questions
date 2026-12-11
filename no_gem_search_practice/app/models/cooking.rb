class Cooking < ApplicationRecord
  belongs_to :user
  belongs_to :genre
end