Rails.application.routes.draw do
  resources :domains
  resources :people
  get 'batch_revocation/index'
  get 'batch_revocation/destroy'
  resources :certificates
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
  # 失効フォーム表示(GET)と失効申請TSVダウンロード(POST)
  get 'certificates/revoke/:id', to: 'certificates#destroy', as: :revoke_certificate
  post 'certificates/revoke/:id', to: 'certificates#revoke'
  resource :batch_processes
  
  root to: "certificates#index"  
end
