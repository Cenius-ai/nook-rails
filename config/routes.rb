Rails.application.routes.draw do
  devise_for :users

  devise_scope :user do
    authenticated :user do
      root "dashboard#index", as: :authenticated_root
    end
    unauthenticated do
      root "devise/sessions#new"
    end
  end

  resource :profile, only: [:show, :edit, :update], controller: "profile"
  get "/settings", to: "profile#settings"

  resources :clients
  resources :invoices do
    member do
      patch :mark_paid
      patch :mark_unpaid
    end
  end

  get "/dashboard", to: "dashboard#index", as: :dashboard
end
