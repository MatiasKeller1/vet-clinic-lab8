class VetsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_vet, only: [:show, :edit, :update, :destroy]
  def index
    @vets = Vet.order(:last_name, :first_name)
  end

  def show
    @vet = Vet.includes(appointments: { pet: :owner }).find(params[:id])
  end
  def new
    @vet = Vet.new
  end
  def edit
  end
  def create
    @vet = Vet.new(vet_params)
    if @vet.save
      redirect_to @vet, notice: "Veterinarian was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end
  def update
    if @vet.update(vet_params)
      redirect_to @vet, notice: "Veterinarian was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end
  def destroy
    @vet.destroy
    redirect_to vets_path, notice: "Veterinarian was successfully deleted."
  end
  private
  def set_vet
    @vet = Vet.find(params[:id])
  end
  def vet_params
    params.require(:vet).permit(:first_name, :last_name, :email, :phone, :specialization)
  end
end
