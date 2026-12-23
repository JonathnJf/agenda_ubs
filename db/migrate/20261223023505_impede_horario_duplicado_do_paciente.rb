class ImpedeHorarioDuplicadoDoPaciente < ActiveRecord::Migration[8.1]
  def change
    add_index :agendamentos, [ :paciente_id, :data_hora ],
              unique: true,
              where: "status <> 'cancelado'",
              name: "index_agendamentos_ativos_on_paciente_e_data_hora"
  end
end
