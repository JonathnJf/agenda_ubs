class Agendamento < ApplicationRecord
  STATUS = %w[agendado realizado cancelado faltou].freeze

  belongs_to :paciente
  belongs_to :unidade

  attribute :status, default: "agendado"

  validates :data_hora, :especialidade, presence: true
  validates :status, inclusion: { in: STATUS }
  validates :data_hora, uniqueness: { scope: :paciente_id,
            conditions: -> { where.not(status: "cancelado") },
            message: "paciente já tem agendamento nesse horário" }, unless: :cancelado?

  def cancelado?
    status == "cancelado"
  end
end
