# app/models/link.rb

class Link < ApplicationRecord
    belongs_to :user
  # Validações básicas
  validates :original_url, presence: true, format: URI::regexp(%w[http https])
  validates :short_code, presence: true, uniqueness: true


  # Este é o comando chave! Ele garante que o método `generate_short_code`
  # seja executado automaticamente antes de tentar salvar um novo link.
  before_validation :generate_short_code, on: :create

  private

  # Método que gera um código aleatório e único
  def generate_short_code
    # Garante que o campo só seja preenchido se estiver vazio
    return if self.short_code.present?

    self.short_code = SecureRandom.urlsafe_base64(6)
    # Loop para garantir que o código seja único no banco de dados
    while Link.exists?(short_code: self.short_code)
      self.short_code = SecureRandom.urlsafe_base64(6)
    end
  end
end