class ProfileController < ApplicationController
  before_action :authenticate_user!

  def show
    render :edit
  end

  def edit
  end

  def update
    if current_user.update(profile_params)
      redirect_to profile_path, notice: "Profile updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def settings
  end

  private

  def profile_params
    params.require(:user).permit(:email, :password, :password_confirmation, :business_name, :address, :phone)
  end
end
