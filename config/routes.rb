Rails.application.routes.draw do
  devise_for :users
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html

  resources :users, only: [:show]

  resources :tweets do
    resources :likes, only: [:create, :destroy]
  end

  resources :posts do
    resources :userlikes, only: [:create, :destroy]
  end

  get 'maps/index'
  resources :maps, only: [:index]

  get 'posts/:post_id/userlikes' => 'userlikes#create'
  get 'posts/:post_id/userlikes/:id' => 'userlikes#destroy'
  get "hello/index" => "hello#index"
  get "hello/link" => "hello#link"
  get "tweets" => "tweets#index"
  get "tweets/new" => "tweets#new"
  root "hello#index"
end

