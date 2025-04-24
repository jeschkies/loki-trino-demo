Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  constraints(subdomain: /^(?!www)(\w+)/) do
    devise_for :users
    resources :todos do
      member do
        patch :toggle
      end
    end
    root to: "todos#index"
  end
  
  constraints(subdomain: '') do
    resources :accounts, only: [:new, :create]
    root to: "accounts#new"
  end
end
