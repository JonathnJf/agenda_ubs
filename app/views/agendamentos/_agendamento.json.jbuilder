json.extract! agendamento, :id, :paciente_id, :unidade_id, :data_hora, :especialidade, :status, :created_at, :updated_at
json.url agendamento_url(agendamento, format: :json)
