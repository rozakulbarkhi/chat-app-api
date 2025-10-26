class Room < ApplicationRecord
  has_many :messages, dependent: :destroy

  validates :name, presence: true, uniqueness: true
  validate :name_must_be_string

  private

  def name_must_be_string
    errors.add(:name, 'must be a string') unless name.is_a?(String)
  end
end
