Rails.application.routes.draw do
  post "/graphql", to: "graphql#execute"
  # Rota da Interface GraphiQL (Só funciona em desenvolvimento)
  if Rails.env.development?
    mount GraphiQL::Rails::Engine, at: "/graphiql", graphql_path: "/graphql"
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  resources :cost_centers, only: [:index, :create]
  resources :financial_responsibles, only: [:create, :show] do
    member do
      get 'payment_plans', to: 'financial_responsibles#list_payment_plans'
      get 'charges', to: 'financial_responsibles#list_charges'
      get 'charges/count', to: 'financial_responsibles#count_charges'
    end
  end
  resources :payment_plans, only: [:create, :show] do
    member do
      get 'total'
    end
  end
  resources :charges, only: [] do
    resources :payments, only: [:create]
  end
  # Defines the root path route ("/")
  # root "posts#index"
end
