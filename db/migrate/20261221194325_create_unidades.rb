class CreateUnidades < ActiveRecord::Migration[8.1]
  def change
    create_table :unidades do |t|
      t.string :nome
      t.string :cnes
      t.string :bairro
      t.string :telefone

      t.timestamps
    end
  end
end
