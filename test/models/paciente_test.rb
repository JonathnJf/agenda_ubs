require "test_helper"

class PacienteTest < ActiveSupport::TestCase
  setup do
    @paciente = Paciente.new(nome: "Paciente Novo", cns: "100000000000009",
                             data_nascimento: "1990-01-01", unidade: unidades(:one))
  end

  test "é válido com nome, CNS, data de nascimento e unidade" do
    assert @paciente.valid?
  end

  test "exige nome e data de nascimento" do
    @paciente.assign_attributes(nome: "", data_nascimento: nil)

    assert_not @paciente.valid?
    assert @paciente.errors.of_kind?(:nome, :blank)
    assert @paciente.errors.of_kind?(:data_nascimento, :blank)
  end

  test "exige unidade" do
    @paciente.unidade = nil

    assert_not @paciente.valid?
    assert @paciente.errors.include?(:unidade)
  end

  test "exige CNS com exatamente 15 dígitos" do
    [ nil, "10000000000000", "1000000000000099", "10000000000000a", "100000000000009\n" ].each do |cns|
      @paciente.cns = cns

      assert_not @paciente.valid?, "#{cns.inspect} deveria ser inválido"
      assert_includes @paciente.errors[:cns], "deve ter 15 dígitos"
    end
  end

  test "não aceita CNS repetido" do
    @paciente.cns = pacientes(:one).cns

    assert_not @paciente.valid?
    assert @paciente.errors.of_kind?(:cns, :taken)
  end

  test "não é excluído quando tem agendamentos" do
    paciente = pacientes(:one)

    assert_no_difference("Paciente.count") { assert_not paciente.destroy }
    assert paciente.errors.any?
  end

  test "o banco recusa campos obrigatórios nulos" do
    %i[ nome cns data_nascimento ].each do |campo|
      registro = @paciente.dup
      registro[campo] = nil

      assert_raises(ActiveRecord::NotNullViolation, "#{campo} deveria ser obrigatório") do
        registro.save!(validate: false)
      end
    end
  end

  test "o banco recusa CNS repetido" do
    @paciente.cns = pacientes(:one).cns

    assert_raises(ActiveRecord::RecordNotUnique) { @paciente.save!(validate: false) }
  end
end
