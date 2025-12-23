Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"

  # config/routes.rb
post '/login', to: 'auth#login'
post "/api/v1/login", to: "api/v1/sessions#create"
post "/api/v1/signup", to: "api/v1/sessions#signup"
post 'signup', to: 'api/v1/sessions#signup'
namespace :api do
  namespace :v1 do
    post "login", to: "sessions#create"
    post 'signup', to: 'auth#signup'

  end
end

end
