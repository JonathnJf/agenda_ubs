json.extract! paciente, :id, :nome, :cns, :data_nascimento, :telefone, :unidade_id, :created_at, :updated_at
json.url paciente_url(paciente, format: :json)
