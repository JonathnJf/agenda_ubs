class CreatePacientes < ActiveRecord::Migration[8.1]
  def change
    create_table :pacientes do |t|
      t.string :nome
      t.string :cns
      t.date :data_nascimento
      t.string :telefone
      t.references :unidade, null: false, foreign_key: true

      t.timestamps
    end
  end
end
