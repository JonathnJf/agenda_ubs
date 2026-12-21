require "application_system_test_case"

class AgendamentosTest < ApplicationSystemTestCase
  test "marca um agendamento a partir da página inicial" do
    visit root_url
    assert_selector "h1", text: "Agendamentos"

    click_on "Novo agendamento"
    select "Paciente Um", from: "Paciente"
    select "UBS Centro", from: "Unidade"
    fill_in "Data e hora", with: Time.zone.local(2027, 1, 15, 9, 30)
    fill_in "Especialidade", with: "Odontologia"
    click_on "Criar Agendamento"

    assert_text "Agendamento criado com sucesso."
    assert_text "15/01/2027 às 09:30"
    assert_text "Odontologia"
  end

  test "mostra os erros ao salvar sem preencher" do
    visit new_agendamento_url
    click_on "Criar Agendamento"

    assert_text "Não foi possível salvar o agendamento"
    assert_text "Data e hora não pode ficar em branco"
  end
end
