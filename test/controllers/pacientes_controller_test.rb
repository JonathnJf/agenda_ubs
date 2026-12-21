require "test_helper"

class PacientesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @paciente = pacientes(:one)
  end

  test "should get index" do
    get pacientes_url
    assert_response :success
  end

  test "should get new" do
    get new_paciente_url
    assert_response :success
  end

  test "should create paciente" do
    assert_difference("Paciente.count") do
      post pacientes_url, params: { paciente: { cns: "100000000000003", data_nascimento: @paciente.data_nascimento, nome: @paciente.nome, telefone: @paciente.telefone, unidade_id: @paciente.unidade_id } }
    end

    assert_redirected_to paciente_url(Paciente.last)
  end

  test "should show paciente" do
    get paciente_url(@paciente)
    assert_response :success
  end

  test "should get edit" do
    get edit_paciente_url(@paciente)
    assert_response :success
  end

  test "should update paciente" do
    patch paciente_url(@paciente), params: { paciente: { cns: @paciente.cns, data_nascimento: @paciente.data_nascimento, nome: @paciente.nome, telefone: @paciente.telefone, unidade_id: @paciente.unidade_id } }
    assert_redirected_to paciente_url(@paciente)
  end

  test "should destroy paciente" do
    paciente = Paciente.create!(nome: "Sem agenda", cns: "100000000000004", data_nascimento: "2000-01-01", unidade: unidades(:one))

    assert_difference("Paciente.count", -1) do
      delete paciente_url(paciente)
    end

    assert_redirected_to pacientes_url
  end

  test "should not destroy paciente with agendamentos" do
    assert_no_difference("Paciente.count") do
      delete paciente_url(@paciente)
    end

    assert_redirected_to paciente_url(@paciente)
    assert flash[:alert].present?
  end
end
