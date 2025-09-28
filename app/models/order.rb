class Order < ApplicationRecord
  belongs_to :user, optional: true
  has_many :line_items, dependent: :destroy

  enum status: { pending: 0, paid: 1, fulfilled: 2, cancelled: 3 }

  validates :total_cents, numericality: { greater_than_or_equal_to: 0 }
end
