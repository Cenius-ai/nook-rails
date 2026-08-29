class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :clients, dependent: :destroy
  has_many :invoices, dependent: :destroy

  validates :business_name, length: { maximum: 200 }
  validates :address, length: { maximum: 500 }
  validates :phone, length: { maximum: 30 }
end
