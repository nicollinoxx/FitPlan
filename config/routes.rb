Rails.application.routes.draw do
  get "manifest"       => "rails/pwa#manifest",       as: :pwa_manifest
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  get "welcome", to: "welcome#index"
  get    "sign_in", to: "sessions#new"
  post   "sign_in", to: "sessions#create"
  get    "sign_up", to: "registrations#new"
  post   "sign_up", to: "registrations#create"

  get '/auth/:provider/callback', to: 'sessions#omniauth'
  get '/auth/:provider/handoff',  to: 'sessions/handoffs#show', as: :session_handoff, constraints: { provider: /google_oauth2|facebook/ }
  get '/session_handoff',         to: 'sessions/handoffs#status', as: :session_handoff_status
  get '/auth/failure',           to: 'sessions#omniauth'

  resources :sessions, only: [:index, :show, :destroy]
  resource  :password, only: [:edit, :update]
  namespace :identity do
    resource :settings,           only: [:show]
    resource :email,              only: [:edit, :update]
    resource :email_verification, only: [:show, :create]
    resource :password_reset,     only: [:new,  :edit, :create, :update]
    resource :profile,            only: [:show, :edit, :update]
    resource :avatar,             only: [:update, :destroy]
    resource :healthy_metric,     except: [:destroy]
  end

  namespace :social do
    resources :profiles, only: [:index, :show], param: :handle do
      member do
        post   :follow
        delete :unfollow
        get :followers
        get :followings
      end
    end
  end

  namespace :open_router do
    resource :connection, only: :destroy do
      get :callback
    end
    resource :usage, only: :show
  end

  resource :recommendation, only: %i[ new create ]

  namespace :sheets do
    resource :generation, only: :create
    resources :shares, only: [:index, :new, :create, :show, :destroy] do
      resources :requests, only: [:update, :destroy], shallow: true do
        get :preview_content, on: :member
      end
    end
  end

  resources :sheets, except: :show do
    resource :completion, only: %i[create destroy], module: :sheets
    resource :position, only: :update, module: :sheets

    post  "workouts/generation", to: "workouts/generations#create", as: :workouts_generation
    patch "workouts/generation", to: "workouts/generations#update"
    post  "diets/generation",    to: "diets/generations#create",    as: :diets_generation
    patch "diets/generation",    to: "diets/generations#update"

    resources :diets, except: :show do
      resource :completion, only: %i[create destroy], module: :diets
      resource :position, only: :update, module: :diets
    end

    resources :workouts, except: :show do
      resource :completion, only: %i[create destroy], module: :workouts
      resource :position, only: :update, module: :workouts
      resources :videos, only: [:destroy], module: :workouts
    end
  end

  resource :dashboard, only: [:show] do
    get :charts
  end

  resource :rankings, only: [] do
    get :global
    get :friends
  end

  root 'sheets#index'
  patch "set_locale/(:locale)", to: "application#change_locale", as: :set_locale

  get "up" => "rails/health#show", as: :rails_health_check
end
