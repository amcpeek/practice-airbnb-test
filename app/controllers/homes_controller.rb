class HomesController < ApplicationController
  before_action :set_home, only: %i[ show edit update destroy ]
  before_action :authorize_owner, only: %i[ edit update destroy ]

  # GET /homes or /homes.json
  def index
    @homes = Home.all
  end

  # GET /homes/1 or /homes/1.json
  def show
    @reviews = @home.reviews.includes(:author).order(created_at: :desc)
    @review = Review.new
  end

  # GET /homes/new
  def new
    @home = Home.new
  end

  # GET /homes/1/edit
  def edit
  end

  # POST /homes or /homes.json
  def create
    @home = Home.new(home_params)
    @home.owner = current_user

    respond_to do |format|
      if @home.save
        format.html { redirect_to @home, notice: "Home was successfully created." }
        format.json { render :show, status: :created, location: @home }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @home.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /homes/1 or /homes/1.json
  def update
    respond_to do |format|
      if @home.update(home_params)
        format.html { redirect_to @home, notice: "Home was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @home }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @home.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /homes/1 or /homes/1.json
  def destroy
    @home.destroy!

    respond_to do |format|
      format.html { redirect_to homes_path, notice: "Home was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_home
      @home = Home.find(params.expect(:id))
    end

    # Check if current user is the owner of the home
    def authorize_owner
      unless current_user && @home.owner == current_user
        redirect_to @home, alert: "You are not authorized to perform this action."
      end
    end

    # Only allow a list of trusted parameters through.
    def home_params
      params.expect(home: [ :address, :state, :num_guests, :available, :date_posted, :date_updated, :price_per_night, :home_type, :image_url ])
    end
end
