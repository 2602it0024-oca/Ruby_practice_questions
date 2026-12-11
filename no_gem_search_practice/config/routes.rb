Rails.application.routes.draw do
  devise_for :users

  root "cookings#index"

  resources :cookings
  resources :genres, only: [:new, :create]
end