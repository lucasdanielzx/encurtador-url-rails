# config/routes.rb

Rails.application.routes.draw do
  
  # ROTAS DE AUTENTICAÇÃO E USUÁRIOS
  
  # 1. Rotas para Registro (Sign Up): Cria new_user_path (GET) e users_path (POST)
  resources :users, only: [:new, :create] 

  # 2. Rotas para Sessão (Sign In/Out): resource :session cria rotas new_session_path, session_path
  resource :session 

  # 3. Rotas para Recuperação de Senha
  resources :passwords, param: :token
  
  # ROTAS DA APLICAÇÃO (LINKS)
  
  # 4. Rotas para a página de encurtar: resources :links cria links_path (GET -> index) e links_path (POST -> create)
  # Isso substitui os antigos get "links/index" e get "links/create"
  resources :links, only: [:index, :create]
  
  # 5. Rota específica de redirecionamento (URL curta)
  get "/:short_code", to: "links#redirect", as: "short"

  # ROTA RAIZ
  
  # 6. Rota Raiz (Página Inicial)
  root "links#index"
end