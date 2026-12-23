require "test_helper"

class SeedsTest < ActiveSupport::TestCase
  test "cria os dados de demonstração sem duplicar ao rodar de novo" do
    contagens = %w[ Unidade.count Paciente.count Agendamento.count ]

    assert_difference(contagens.zip([ 3, 6, 8 ]).to_h) { Rails.application.load_seed }
    assert_no_difference(contagens) { Rails.application.load_seed }
  end
end
