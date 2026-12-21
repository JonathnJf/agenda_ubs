class AgendamentosController < ApplicationController
  before_action :set_agendamento, only: %i[ show edit update destroy ]

  # GET /agendamentos or /agendamentos.json
  def index
    @agendamentos = Agendamento.includes(:paciente, :unidade)
  end

  # GET /agendamentos/1 or /agendamentos/1.json
  def show
  end

  # GET /agendamentos/new
  def new
    @agendamento = Agendamento.new
  end

  # GET /agendamentos/1/edit
  def edit
  end

  # POST /agendamentos or /agendamentos.json
  def create
    @agendamento = Agendamento.new(agendamento_params)

    respond_to do |format|
      if @agendamento.save
        format.html { redirect_to @agendamento, notice: "Agendamento criado com sucesso." }
        format.json { render :show, status: :created, location: @agendamento }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @agendamento.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /agendamentos/1 or /agendamentos/1.json
  def update
    respond_to do |format|
      if @agendamento.update(agendamento_params)
        format.html { redirect_to @agendamento, notice: "Agendamento atualizado com sucesso.", status: :see_other }
        format.json { render :show, status: :ok, location: @agendamento }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @agendamento.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /agendamentos/1 or /agendamentos/1.json
  def destroy
    @agendamento.destroy!

    respond_to do |format|
      format.html { redirect_to agendamentos_path, notice: "Agendamento excluído com sucesso.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_agendamento
      @agendamento = Agendamento.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def agendamento_params
      params.expect(agendamento: [ :paciente_id, :unidade_id, :data_hora, :especialidade, :status ])
    end
end
