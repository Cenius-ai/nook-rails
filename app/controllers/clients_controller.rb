class ClientsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_client, only: [:show, :edit, :update, :destroy]

  def index
    @clients = current_user.clients.order(:name)
  end

  def show
    @invoices = @client.invoices.recent.limit(5)
  end

  def new
    @client = current_user.clients.build
  end

  def edit
  end

  def create
    @client = current_user.clients.build(client_params)
    if @client.save
      redirect_to @client, notice: "Client created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @client.update(client_params)
      redirect_to @client, notice: "Client updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @client.destroy
    redirect_to clients_url, notice: "Client was deleted."
  end

  private

  def set_client
    @client = current_user.clients.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to clients_url, alert: "Client not found."
  end

  def client_params
    params.require(:client).permit(:name, :email, :address, :phone)
  end
end
