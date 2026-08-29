class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @invoices = current_user.invoices.recent.limit(5)
    @total_invoices = current_user.invoices.count
    @unpaid_count = current_user.invoices.where(status: :unpaid).count
    @paid_count = current_user.invoices.where(status: :paid).count
    @overdue_count = current_user.invoices.where(status: :overdue).count
    @outstanding_cents = current_user.invoices.outstanding.sum(:total_cents)
    @paid_cents = current_user.invoices.paid.sum(:total_cents)
    @overdue_cents = current_user.invoices.overdue.sum(:total_cents)

    # Auto-mark overdue
    current_user.invoices.unpaid.where("due_date < ?", Date.current).update_all(status: 2)
  end
end
