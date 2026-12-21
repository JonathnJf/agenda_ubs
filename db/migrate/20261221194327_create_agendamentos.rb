class CreateAgendamentos < ActiveRecord::Migration[8.1]
  def change
    create_table :agendamentos do |t|
      t.references :paciente, null: false, foreign_key: true
      t.references :unidade, null: false, foreign_key: true
      t.datetime :data_hora
      t.string :especialidade
      t.string :status

      t.timestamps
    end
  end
end
