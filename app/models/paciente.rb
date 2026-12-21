class Paciente < ApplicationRecord
  belongs_to :unidade
  has_many :agendamentos, dependent: :restrict_with_error

  validates :nome, :data_nascimento, presence: true
  validates :cns, presence: true, uniqueness: true,
                  format: { with: /\A\d{15}\z/, message: "deve ter 15 dígitos" }
end
