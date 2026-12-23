require "test_helper"

class UnidadeTest < ActiveSupport::TestCase
  setup do
    @unidade = Unidade.new(nome: "UBS Nova", cnes: "1111111")
  end

  test "é válida com nome e CNES" do
    assert @unidade.valid?
  end

  test "exige nome" do
    @unidade.nome = ""

    assert_not @unidade.valid?
    assert @unidade.errors.of_kind?(:nome, :blank)
  end

  test "exige CNES com exatamente 7 dígitos" do
    [ nil, "123456", "12345678", "12345a7", "1234567\n" ].each do |cnes|
      @unidade.cnes = cnes

      assert_not @unidade.valid?, "#{cnes.inspect} deveria ser inválido"
      assert_includes @unidade.errors[:cnes], "deve ter 7 dígitos"
    end
  end

  test "não aceita CNES repetido" do
    @unidade.cnes = unidades(:one).cnes

    assert_not @unidade.valid?
    assert @unidade.errors.of_kind?(:cnes, :taken)
  end

  test "não é excluída quando tem pacientes" do
    unidade = unidades(:one)
    unidade.agendamentos.destroy_all

    assert_no_difference("Unidade.count") { assert_not unidade.destroy }
    assert unidade.errors.any?
  end

  test "o banco recusa campos obrigatórios nulos" do
    %i[ nome cnes ].each do |campo|
      registro = @unidade.dup
      registro[campo] = nil

      assert_raises(ActiveRecord::NotNullViolation, "#{campo} deveria ser obrigatório") do
        registro.save!(validate: false)
      end
    end
  end

  test "o banco recusa CNES repetido" do
    @unidade.cnes = unidades(:one).cnes

    assert_raises(ActiveRecord::RecordNotUnique) { @unidade.save!(validate: false) }
  end
end
