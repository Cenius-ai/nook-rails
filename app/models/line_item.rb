class LineItem < ApplicationRecord
  belongs_to :invoice

  validates :description, presence: true, length: { maximum: 500 }
  validates :quantity, numericality: { greater_than: 0, less_than_or_equal_to: 100_000 },
            allow_nil: false
  validates :unit_price_cents, numericality: { greater_than: 0, less_than_or_equal_to: 100_000_000 },
            allow_nil: false

  before_save :compute_line_total_cents

  def unit_price_dollars
    (unit_price_cents || 0) / 100.0
  end

  def unit_price_dollars=(val)
    self.unit_price_cents = (val.to_f * 100).round
  end

  def line_total_dollars
    (quantity || 0) * unit_price_dollars
  end

  private

  def compute_line_total_cents
    self.total_cents = (quantity || 0) * (unit_price_cents || 0)
  end
end
