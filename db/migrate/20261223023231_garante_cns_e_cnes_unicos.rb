class GaranteCnsECnesUnicos < ActiveRecord::Migration[8.1]
  def change
    add_index :unidades, :cnes, unique: true
    add_index :pacientes, :cns, unique: true
  end
end
