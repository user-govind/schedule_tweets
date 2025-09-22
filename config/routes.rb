Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  get "sign_up" => "registration#new"
  post "sign_up" => "registration#create"
  get "sign_in" => "sessions#new"
  post "sign_in" => "sessions#create"
  get "users" => "registrations#index"
  delete "logout" => "sessions#destroy"
  get "password/reset" => "password#new"
  post "password/reset" => "password#create"
  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  get "about" => "about#index"
  root :to => "main#index"
  # Defines the root path route ("/")
  # root "posts#index"
end
