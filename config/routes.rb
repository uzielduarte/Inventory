Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :customers
  resources :products

  resources :orders do
    resources :order_items, only: [ :create, :destroy ]
  end

  root "orders#index"
end
