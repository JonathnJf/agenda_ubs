require "test_helper"

class AgendamentoTest < ActiveSupport::TestCase
  setup do
    @existente = agendamentos(:one)
    @agendamento = Agendamento.new(paciente: pacientes(:one), unidade: unidades(:one),
                                   data_hora: @existente.data_hora + 1.day, especialidade: "Odontologia")
  end

  test "é válido com paciente, unidade, data e especialidade" do
    assert @agendamento.valid?
  end

  test "começa com status agendado" do
    assert_equal "agendado", Agendamento.new.status
  end

  test "exige data e hora e especialidade" do
    @agendamento.assign_attributes(data_hora: nil, especialidade: "")

    assert_not @agendamento.valid?
    assert @agendamento.errors.of_kind?(:data_hora, :blank)
    assert @agendamento.errors.of_kind?(:especialidade, :blank)
  end

  test "exige paciente e unidade" do
    @agendamento.assign_attributes(paciente: nil, unidade: nil)

    assert_not @agendamento.valid?
    assert @agendamento.errors.include?(:paciente)
    assert @agendamento.errors.include?(:unidade)
  end

  test "aceita somente os status conhecidos" do
    Agendamento::STATUS.each do |status|
      @agendamento.status = status
      assert @agendamento.valid?, "#{status} deveria ser válido"
    end

    @agendamento.status = "inexistente"
    assert_not @agendamento.valid?
    assert @agendamento.errors.of_kind?(:status, :inclusion)
  end

  test "não aceita dois agendamentos do paciente no mesmo horário" do
    @agendamento.data_hora = @existente.data_hora

    assert_not @agendamento.valid?
    assert_includes @agendamento.errors[:data_hora], "paciente já tem agendamento nesse horário"
  end

  test "aceita pacientes diferentes no mesmo horário" do
    @agendamento.assign_attributes(paciente: pacientes(:two), data_hora: @existente.data_hora)

    assert @agendamento.valid?
  end

  test "aceita remarcar no horário de um agendamento cancelado" do
    @existente.update!(status: "cancelado")
    @agendamento.data_hora = @existente.data_hora

    assert @agendamento.valid?
  end

  test "aceita cancelar um agendamento em horário já remarcado" do
    @existente.update!(status: "cancelado")
    @agendamento.update!(data_hora: @existente.data_hora)

    assert @agendamento.update(status: "cancelado")
  end

  test "não aceita reativar um cancelado se o horário já foi remarcado" do
    @existente.update!(status: "cancelado")
    @agendamento.update!(data_hora: @existente.data_hora)

    assert_not @existente.update(status: "agendado")
    assert_includes @existente.errors[:data_hora], "paciente já tem agendamento nesse horário"
  end

  test "o banco recusa campos obrigatórios nulos" do
    %i[ data_hora especialidade status ].each do |campo|
      registro = @agendamento.dup
      registro[campo] = nil

      assert_raises(ActiveRecord::NotNullViolation, "#{campo} deveria ser obrigatório") do
        registro.save!(validate: false)
      end
    end
  end

  test "o banco recusa dois agendamentos ativos do paciente no mesmo horário" do
    @agendamento.data_hora = @existente.data_hora

    assert_raises(ActiveRecord::RecordNotUnique) { @agendamento.save!(validate: false) }
  end

  test "o banco aceita vários cancelados e um ativo no mesmo horário" do
    @existente.update!(status: "cancelado")
    @agendamento.assign_attributes(data_hora: @existente.data_hora, status: "cancelado")
    ativo = @agendamento.dup
    ativo.status = "agendado"

    assert_difference("Agendamento.count", 2) do
      @agendamento.save!(validate: false)
      ativo.save!(validate: false)
    end
  end
end
