Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  get "/todos", to: "todos#index"
  post "/todos", to: "todos#create"
  patch "/todos/:id", to: "todos#toggle_todo"

  namespace :api, defaults: { format: :json } do
    namespace :v1 do
      get "/todos", to: "todos#index"
      post "/todos", to: "todos#create"
      patch "/todos/:id", to: "todos#toggle_todo"
    end
  end

end
