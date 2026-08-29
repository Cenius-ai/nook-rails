class Client < ApplicationRecord
  belongs_to :user
  has_many :invoices, dependent: :nullify

  validates :name, presence: true, length: { maximum: 200 }
  validates :email, length: { maximum: 200 }, allow_blank: true,
            format: { with: /\A[^@\s]+@[^@\s]+\z/, allow_blank: true }
  validates :address, length: { maximum: 500 }, allow_blank: true
  validates :phone, length: { maximum: 30 }, allow_blank: true
end
