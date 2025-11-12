class Tweet < ApplicationRecord
    belongs_to :user
    has_many :comments, dependent: :destroy
    has_many :likes, dependent: :destroy
    has_many :liked_users, through: :likes, source: :user
    has_one_attached :image
    has_many :comments, dependent: :destroy
  
    mount_uploader :artist, ImageUploader
end
