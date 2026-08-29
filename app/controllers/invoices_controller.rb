class InvoicesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_invoice, only: [:show, :edit, :update, :destroy, :mark_paid, :mark_unpaid]

  def index
    @invoices = current_user.invoices.recent

    if params[:status].present? && Invoice.statuses.key?(params[:status])
      @invoices = @invoices.by_status(params[:status])
    end

    if params[:search].present?
      @invoices = @invoices.search_by_client(params[:search])
    end

    if params[:date_from].present?
      @invoices = @invoices.where("issue_date >= ?", params[:date_from])
    end

    if params[:date_to].present?
      @invoices = @invoices.where("issue_date <= ?", params[:date_to])
    end

    @invoices = @invoices.includes(:client)
  end

  def show
    @line_items = @invoice.line_items
  end

  def new
    @invoice = current_user.invoices.build(
      issue_date: Date.current,
      due_date: Date.current + 30.days
    )
    @invoice.line_items.build
    @clients = current_user.clients.order(:name)
  end

  def edit
    @clients = current_user.clients.order(:name)
  end

  def create
    @invoice = current_user.invoices.build(invoice_params)
    if @invoice.save
      redirect_to @invoice, notice: "Invoice created successfully."
    else
      @clients = current_user.clients.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @invoice.update(invoice_params)
      redirect_to @invoice, notice: "Invoice updated successfully."
    else
      @clients = current_user.clients.order(:name)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @invoice.destroy
    redirect_to invoices_url, notice: "Invoice was deleted."
  end

  def mark_paid
    @invoice.update!(status: :paid)
    redirect_to @invoice, notice: "Invoice marked as paid."
  end

  def mark_unpaid
    @invoice.update!(status: :unpaid)
    redirect_to @invoice, notice: "Invoice marked as unpaid."
  end

  private

  def set_invoice
    @invoice = current_user.invoices.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to invoices_url, alert: "Invoice not found."
  end

  def invoice_params
    params.require(:invoice).permit(
      :client_id, :issue_date, :due_date, :notes,
      line_items_attributes: [:id, :description, :quantity, :unit_price_dollars, :_destroy]
    )
  end
end
