Rails.application.routes.draw do
  devise_for :users
  root to: 'products#index'
  resources :products, only: [:index, :show]
  resource :cart, only: [:show]
  resources :line_items, only: [:create, :update, :destroy]
  resources :orders, only: [:new, :create, :show]

  namespace :admin do
    resources :products
    resources :categories
    resources :orders, only: [:index, :show, :update]
  end

  namespace :api do
    namespace :v1 do
      resources :products
      resources :orders, only: [:index, :show, :create]
      post 'auth/login', to: 'authentication#login'
    end
  end
end
