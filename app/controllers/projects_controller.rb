class ProjectsController < ApplicationController
  before_action :set_project, only: [:show, :edit, :update, :destroy, :cambiar_estado]

  # GET /projects or /projects.json
  def index
    @projects = Project.por_prioridad
  end

  # GET /projects/1 or /projects/1.json
  def show
  end

  # GET /projects/new
  def new
    @project = Project.new(
      stage: 'Propuesta',
      priority: 2,
      eta: Date.current + 7.days
    )
  end

  # GET /projects/1/edit
  def edit
  end

  # POST /projects or /projects.json
  def create
    @project = Project.new(project_params)

    if @project.save
      redirect_to @project, notice: 'Proyecto creado exitosamente.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /projects/1 or /projects/1.json
  def update
    if @project.update(project_params)
      redirect_to @project, notice: 'Proyecto actualizado exitosamente.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /projects/1 or /projects/1.json
  def destroy
    @project.destroy
    redirect_to projects_url, notice: 'Proyecto eliminado exitosamente.'
  end

  def cambiar_estado
    nueva_etapa = params[:nueva_etapa]
    if Project::ETAPAS.include?(nueva_etapa)
      @project.update(stage: nueva_etapa)
      redirect_to projects_path, notice: "Estado cambiado a #{nueva_etapa}"
    else
      redirect_to projects_path, alert: "Estado no válido"
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_project
      @project = Project.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def project_params
      params.require(:project).permit(:name, :stage, :priority, :eta, :next_activity_date)
    end
end
