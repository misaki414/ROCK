Rails.application.routes.draw do
  root 'tweets#index'
  get 'tweets/:tweet_id/likes' => 'likes#create'
  get 'tweets/:tweet_id/likes/:id' => 'likes#destroy'
  resources :tweets

  devise_for :users
  resources :users, only: [:show]
  resources :tweets do 
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create]
  end
  resources :tweets do
    resources :comments, only: [:create]
  end

  resources :perfumes, only: [:new, :create, :show]
end
