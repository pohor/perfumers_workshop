Rails.application.routes.draw do
  namespace :admin do
    resources :users, only: [ :index ] do
      member do
        patch :toggle_access
      end
    end
  end
  devise_for :users

  authenticated :user do
    root "dashboard#index", as: :authenticated_root
  end

  root "pages#home"

  resources :scent_notes
  get "scent_circle", to: "scent_notes#circle"
  resources :ingredients

  resources :formulas do
    member do
      post :duplicate
      get :compliance
    end
    resources :formula_ingredients, only: [ :create, :update, :destroy ]
  end

  resources :inventory_items
  resources :ifra_ingredients, only: [ :index, :show ]

  get "up" => "rails/health#show", as: :rails_health_check
end
