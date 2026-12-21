class Unidade < ApplicationRecord
  has_many :pacientes, dependent: :restrict_with_error
  has_many :agendamentos, dependent: :restrict_with_error

  validates :nome, presence: true
  validates :cnes, presence: true, uniqueness: true,
                   format: { with: /\A\d{7}\z/, message: "deve ter 7 dígitos" }
end
