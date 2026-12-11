class NotesController < ApplicationController
  before_action :set_workspace
  before_action :set_contact
  before_action :set_note, only: [:edit, :update, :destroy]

  def index
    load_notes
    @note = current_user.notes.build(contact: @contact)
  end

  def create
    @note = current_user.notes.build(note_params)
    @note.contact = @contact

    if @note.save
      redirect_to workspace_contact_notes_path(@workspace, @contact), notice: "Note created."
    else
      load_notes
      render :index, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @note.update(note_params)
      redirect_to workspace_contact_notes_path(@workspace, @contact), notice: "Note updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @note.destroy
    redirect_to workspace_contact_notes_path(@workspace, @contact), notice: "Note deleted."
  end

  private

  def set_contact
    @contact = @workspace.contacts.find(params[:contact_id])
  end

  def set_note
    @note = current_user.notes.where(contact_id: @contact.id).find(params[:id])
  end

  def load_notes
    @notes = current_user.notes.where(contact_id: @contact.id).order(created_at: :desc)
  end

  def note_params
    params.require(:note).permit(:body)
  end
end
