class ScentNotesController < ApplicationController
  before_action :set_scent_note, only: [ :show, :edit, :update, :destroy ]

  def index
    scent_notes = ScentNote.order(:name)
    scent_notes = scent_notes.where(scent_family: params[:scent_family]) if params[:scent_family].present?
    scent_notes = scent_notes.where(note_type: params[:note_type]) if params[:note_type].present?
    scent_notes = scent_notes.where(volatility: params[:volatility]) if params[:volatility].present?
    scent_notes = scent_notes.where(longevity: params[:longevity]) if params[:longevity].present?
    scent_notes = scent_notes.where(intensity: params[:intensity]) if params[:intensity].present?
    if params[:characteristics].present?
      Array(params[:characteristics]).each do |char|
        scent_notes = scent_notes.where("characteristics LIKE ?", "%#{char}%")
      end
    end
    scent_notes = scent_notes.where("name LIKE ?", "%#{params[:search]}%") if params[:search].present?
    @pagy, @scent_notes = pagy(scent_notes)
  end

  def show
    @suggested_pairings = @scent_note.suggested_pairings(limit: 300)
    @connection_graph = ScentConnectionGraphBuilder.new(@scent_note).build
  end

  def circle
  end

  def new
    @scent_note = ScentNote.new
  end

  def edit
  end

  def create
    @scent_note = ScentNote.new(scent_note_params)

    if @scent_note.save
      redirect_to @scent_note, notice: "Scent note was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @scent_note.update(scent_note_params)
      redirect_to @scent_note, notice: "Scent note was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @scent_note.destroy
    redirect_to scent_notes_path, notice: "Scent note was successfully deleted.", status: :see_other
  end

  private

  def set_scent_note
    @scent_note = ScentNote.find_by(slug: params[:id])
    unless @scent_note
      redirect_to scent_notes_path, alert: "That scent note no longer exists."
    end
  end

  def scent_note_params
    params.require(:scent_note).permit(:name, :scent_family, :note_type, :description, :cas_number,
      :volatility, :longevity, :intensity, :olfactive_profile, :characteristics,
      :synonyms, :extraction_method, :blending_tip,
      :botanical_source, :geographic_origin, :producer,
      :blotter_hours, :ifra_ingredient_id)
  end
end
