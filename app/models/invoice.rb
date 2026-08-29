class Invoice < ApplicationRecord
  belongs_to :user
  belongs_to :client, optional: true
  has_many :line_items, dependent: :destroy

  enum :status, { unpaid: 0, paid: 1, overdue: 2 }

  validates :invoice_number, presence: true
  validates :issue_date, presence: true
  validates :due_date, presence: true
  validates :notes, length: { maximum: 2000 }, allow_blank: true
  validate :due_date_after_issue_date

  accepts_nested_attributes_for :line_items, allow_destroy: true, reject_if: :all_blank

  before_save :compute_total_cents
  before_validation :set_invoice_number, on: :create

  scope :by_status, ->(status) { where(status: status) if status.present? }
  scope :search_by_client, ->(query) {
    return all if query.blank?
    sanitized = "%#{ActiveRecord::Base.sanitize_sql_like(query)}%"
    joins(:client).where("clients.name LIKE ?", sanitized)
  }
  scope :recent, -> { order(created_at: :desc) }
  scope :outstanding, -> { where(status: [:unpaid, :overdue]) }

  def total_dollars
    (total_cents || 0) / 100.0
  end

  def overdue?
    unpaid? && due_date < Date.current
  end

  private

  def compute_total_cents
    self.total_cents = line_items.reject(&:marked_for_destruction?).sum do |li|
      (li.quantity || 0) * (li.unit_price_cents || 0)
    end
  end

  def set_invoice_number
    return if invoice_number.present?
    max_num = user.invoices.maximum(:invoice_number)
    next_num = max_num.present? ? max_num.gsub(/\D/, "").to_i + 1 : 1
    self.invoice_number = "INV-#{next_num.to_s.rjust(4, "0")}"
  end

  def due_date_after_issue_date
    return unless issue_date && due_date
    if due_date < issue_date
      errors.add(:due_date, "must be on or after the issue date")
    end
  end
end
