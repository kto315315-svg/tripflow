Rails.application.routes.draw do
  devise_for :users

  resources :trips do
    resources :spots do
      member do
        patch :toggle
      end
    end
    resources :logs, only: [:new, :create, :show, :edit, :update, :destroy]
    resources :documents, only: [:new, :create, :destroy]
    resources :checklist_items, only: [:index, :create, :update, :destroy]
    resources :expenses, only: [:index, :new, :create, :destroy]
    member do
      get  :live
      get  :review
      get  :share
      post :copy_text
    end
  end

  get "/timeline", to: "timeline#index", as: :timeline
  get "/s/:token", to: "trips#shared", as: :shared_trip
  get "up" => "rails/health#show", as: :rails_health_check
  root "trips#index"
end