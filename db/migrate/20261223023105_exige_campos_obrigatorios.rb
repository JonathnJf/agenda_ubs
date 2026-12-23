class ExigeCamposObrigatorios < ActiveRecord::Migration[8.1]
  def change
    change_column_null :unidades, :nome, false
    change_column_null :unidades, :cnes, false

    change_column_null :pacientes, :nome, false
    change_column_null :pacientes, :cns, false
    change_column_null :pacientes, :data_nascimento, false

    change_column_null :agendamentos, :data_hora, false
    change_column_null :agendamentos, :especialidade, false
    change_column_default :agendamentos, :status, from: nil, to: "agendado"
    change_column_null :agendamentos, :status, false
  end
end
