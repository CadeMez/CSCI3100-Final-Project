class ContactsController < ApplicationController
  before_action :set_workspace
  before_action :set_contact, only: [:show, :edit, :update, :destroy]
  before_action :authorize_contact_deletion, only: :destroy

  def index
    contacts = @workspace.contacts
    contacts = contacts.search(params[:q]) if params[:q].present?
    @contacts = contacts.order(:name)
  end

  def show
    @notes = current_user.notes.where(contact_id: @contact.id).order(created_at: :desc)
    @follow_ups = current_user.follow_ups.where(contact_id: @contact.id).order(due_on: :asc)
  end

  def new
    @contact = @workspace.contacts.build
  end

  def create
    @contact = @workspace.contacts.build(contact_params)

    if @contact.save
      redirect_to workspace_contact_path(@workspace, @contact), notice: "Contact created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @contact.update(contact_params)
      redirect_to workspace_contact_path(@workspace, @contact), notice: "Contact updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @contact.destroy
    redirect_to workspace_contacts_path(@workspace), notice: "Contact deleted."
  end

  private

  def set_contact
    @contact = @workspace.contacts.find(params[:id])
  end

  def authorize_contact_deletion
    return if current_user.owner_of?(@workspace)

    redirect_to workspace_contacts_path(@workspace), alert: "Only the workspace owner can delete contacts."
  end

  def contact_params
    params.require(:contact).permit(:name, :email, :phone, :details)
  end
end
