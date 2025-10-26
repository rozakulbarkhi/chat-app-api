class Message < ApplicationRecord
  belongs_to :room

  validates :content, presence: true, length: { minimum: 1, maximum: 500 }
end