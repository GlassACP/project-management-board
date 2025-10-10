Rails.application.routes.draw do
  resources :projects do
    member do
      patch :cambiar_estado
    end
  end
  
  root 'projects#index'
end