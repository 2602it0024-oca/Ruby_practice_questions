Rails.application.routes.draw do
  devise_for :users

  root "homes#top"

  resources :mypages, only: [:show, :edit, :update]
  resources :posts
  resources :favorites, only: [:create, :destroy]
end
