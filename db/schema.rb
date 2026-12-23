# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_23_023505) do
  create_table "agendamentos", force: :cascade do |t|
    t.integer "paciente_id", null: false
    t.integer "unidade_id", null: false
    t.datetime "data_hora", null: false
    t.string "especialidade", null: false
    t.string "status", default: "agendado", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["paciente_id", "data_hora"], name: "index_agendamentos_ativos_on_paciente_e_data_hora", unique: true, where: "status <> 'cancelado'"
    t.index ["paciente_id"], name: "index_agendamentos_on_paciente_id"
    t.index ["unidade_id"], name: "index_agendamentos_on_unidade_id"
  end

  create_table "pacientes", force: :cascade do |t|
    t.string "nome", null: false
    t.string "cns", null: false
    t.date "data_nascimento", null: false
    t.string "telefone"
    t.integer "unidade_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cns"], name: "index_pacientes_on_cns", unique: true
    t.index ["unidade_id"], name: "index_pacientes_on_unidade_id"
  end

  create_table "unidades", force: :cascade do |t|
    t.string "nome", null: false
    t.string "cnes", null: false
    t.string "bairro"
    t.string "telefone"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cnes"], name: "index_unidades_on_cnes", unique: true
  end

  add_foreign_key "agendamentos", "pacientes"
  add_foreign_key "agendamentos", "unidades"
  add_foreign_key "pacientes", "unidades"
end
