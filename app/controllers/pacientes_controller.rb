class PacientesController < ApplicationController
  before_action :set_paciente, only: %i[ show edit update destroy ]

  # GET /pacientes or /pacientes.json
  def index
    @pacientes = Paciente.includes(:unidade)
  end

  # GET /pacientes/1 or /pacientes/1.json
  def show
  end

  # GET /pacientes/new
  def new
    @paciente = Paciente.new
  end

  # GET /pacientes/1/edit
  def edit
  end

  # POST /pacientes or /pacientes.json
  def create
    @paciente = Paciente.new(paciente_params)

    respond_to do |format|
      if @paciente.save
        format.html { redirect_to @paciente, notice: "Paciente criado com sucesso." }
        format.json { render :show, status: :created, location: @paciente }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @paciente.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /pacientes/1 or /pacientes/1.json
  def update
    respond_to do |format|
      if @paciente.update(paciente_params)
        format.html { redirect_to @paciente, notice: "Paciente atualizado com sucesso.", status: :see_other }
        format.json { render :show, status: :ok, location: @paciente }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @paciente.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /pacientes/1 or /pacientes/1.json
  def destroy
    respond_to do |format|
      if @paciente.destroy
        format.html { redirect_to pacientes_path, notice: "Paciente excluído com sucesso.", status: :see_other }
        format.json { head :no_content }
      else
        format.html { redirect_to @paciente, alert: @paciente.errors.full_messages.to_sentence, status: :see_other }
        format.json { render json: @paciente.errors, status: :unprocessable_content }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_paciente
      @paciente = Paciente.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def paciente_params
      params.expect(paciente: [ :nome, :cns, :data_nascimento, :telefone, :unidade_id ])
    end
end
