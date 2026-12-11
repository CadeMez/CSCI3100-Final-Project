Rails.application.routes.draw do
  devise_for :users, skip: :registrations
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  root "dashboard#show"

  resources :workspaces, only: [:index, :show] do
    resources :memberships, only: [:index, :create, :destroy]

    resources :contacts do
      resources :notes, only: [:index, :create, :edit, :update, :destroy]
      resources :follow_ups, only: [:index, :create, :edit, :update, :destroy]
    end

    resources :events do
      member do
        patch :cancel
      end

      resources :invitations, only: [:create] do
        member do
          patch :respond
        end
      end
    end
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
