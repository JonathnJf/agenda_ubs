require "test_helper"

class AgendamentosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @agendamento = agendamentos(:one)
  end

  test "should get index" do
    get agendamentos_url
    assert_response :success
    assert_select "#agendamentos", /Paciente Um/
    assert_select "#agendamentos", /UBS Centro/
    assert_select "#agendamentos", %r{21/12/2026 às 14:00}
  end

  test "should get new" do
    get new_agendamento_url
    assert_response :success
  end

  test "should create agendamento" do
    assert_difference("Agendamento.count") do
      post agendamentos_url, params: { agendamento: { data_hora: @agendamento.data_hora + 1.day, especialidade: @agendamento.especialidade, paciente_id: @agendamento.paciente_id, status: @agendamento.status, unidade_id: @agendamento.unidade_id } }
    end

    assert_redirected_to agendamento_url(Agendamento.last)
  end

  test "should show agendamento" do
    get agendamento_url(@agendamento)
    assert_response :success
  end

  test "should get edit" do
    get edit_agendamento_url(@agendamento)
    assert_response :success
  end

  test "should update agendamento" do
    patch agendamento_url(@agendamento), params: { agendamento: { data_hora: @agendamento.data_hora, especialidade: @agendamento.especialidade, paciente_id: @agendamento.paciente_id, status: @agendamento.status, unidade_id: @agendamento.unidade_id } }
    assert_redirected_to agendamento_url(@agendamento)
  end

  test "should destroy agendamento" do
    assert_difference("Agendamento.count", -1) do
      delete agendamento_url(@agendamento)
    end

    assert_redirected_to agendamentos_url
  end
end
