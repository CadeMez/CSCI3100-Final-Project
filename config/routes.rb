Rails.application.routes.draw do
  devise_for :users, skip: :registrations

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

  get "up" => "rails/health#show", as: :rails_health_check
end
