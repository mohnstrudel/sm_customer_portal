Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Customer authentication (magic link)
  get "login", to: "sessions#new", as: :login
  delete "logout", to: "sessions#destroy", as: :logout
  post "magic_link", to: "magic_links#create", as: :magic_link
  get "magic_link/sent", to: "magic_links#sent", as: :magic_link_sent
  get "auth/:token", to: "magic_links#show", as: :magic_link_verify

  # Internal admin: warehouse → customer-step mapping
  namespace :admin do
    get "login", to: "sessions#new", as: :login
    post "login", to: "sessions#create"
    delete "logout", to: "sessions#destroy", as: :logout

    resources :steps, except: %i[show]
    resources :mappings, only: %i[update]
    resources :warehouses, only: %i[index] do
      post :sync, on: :collection
    end
    get "dashboard", to: "dashboard#index"
    root to: "dashboard#index"
  end

  resources :orders, only: %i[show]
  resources :conversations, only: %i[index show create] do
    resources :messages, only: %i[create]
  end
  resource :support_email, only: %i[new create]
  get "locale/:locale", to: "locales#update", as: :set_locale

  # Defines the root path route ("/")
  root "dashboard#index"
end
