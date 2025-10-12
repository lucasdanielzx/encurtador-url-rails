# app/controllers/users_controller.rb

class UsersController < ApplicationController
  
  skip_before_action :require_authentication, only: [:new, :create] 

  # Ação para renderizar o formulário de registro (Sign Up)
  def new
    # Inicializa um novo objeto User
    @user = User.new 
  end

  # Ação que recebe os dados do formulário e tenta criar o usuário
  def create
    @user = User.new(user_params)

    if @user.save

      # 2. Redirecione para a página principal.
      redirect_to root_path, notice: "Conta criada com sucesso! Você está logado."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:email_address, :password, :password_confirmation)
  end
end