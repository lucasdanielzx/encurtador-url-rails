# app/controllers/links_controller.rb

class LinksController < ApplicationController
  # 1. Filtro de Autenticação:
  # Garante que as ações 'index' (página principal) e 'create' (criar link)
  # só sejam acessíveis se houver um Current.user logado.
  before_action :require_login, only: [:index, :create] 

  # Ação para a página inicial (mostrar formulário e links)
  def index
    @link = Link.new
    
    # Busca apenas os links do usuário logado
    @links = Current.user.links.order(created_at: :desc)
  end

  # Ação para receber os dados do formulário e criar um novo link
  def create
    @link = Link.new(link_params)
    # Associa o novo link com o usuário atual
    @link.user = Current.user

    if @link.save
      # Se salvou com sucesso
      redirect_to root_path, notice: "Link encurtado com sucesso!"
    else
      # Se deu erro, re-renderiza a página 'index' para mostrar os erros
      @links = Current.user.links.order(created_at: :desc) 
      render :index, status: :unprocessable_entity
    end
  end

  # Ação para redirecionar o link curto para a URL original
  def redirect
    
    link = Link.find_by(short_code: params[:short_code])

    if link
      # Se encontrou, incrementa o contador e redireciona
      link.increment!(:clicks_count)
      redirect_to link.original_url, allow_other_host: true, status: :moved_permanently
    else
      # Se não encontrou, mostra a página de erro 404
      render file: "#{Rails.root}/public/404.html", layout: false, status: :not_found
    end
  end

  private

  # 2. Lógica do Filtro de Autenticação Customizado
  def require_login
    unless Current.user
      # Se não houver um Current.user, redireciona para a página de login
      flash[:alert] = "Você precisa fazer login ou registrar-se para continuar."
      # new_session_path é o caminho criado pelo 'resource :session' no seu routes.rb
      redirect_to new_session_path 
    end
  end

  # Define quais parâmetros do formulário são permitidos (medida de segurança)
  def link_params
    params.require(:link).permit(:original_url)
  end
end