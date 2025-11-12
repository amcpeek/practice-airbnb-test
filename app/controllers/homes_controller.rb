class HomesController < ApplicationController
  include StatesHelper

  before_action :set_home, only: %i[ show edit update destroy ]
  before_action :authorize_owner, only: %i[ edit update destroy ]

  # GET /homes or /homes.json
  def index
    @homes = Home.includes(:reviews).all

    # Filter by availability
    if params[:available].present?
      @homes = @homes.where(available: params[:available] == "true")
    end

    # Filter by state
    if params[:state].present?
      @homes = @homes.where(state: params[:state])
    end

    # Filter by home type
    if params[:home_type].present?
      @homes = @homes.where(home_type: params[:home_type])
    end

    # Filter by max capacity (show homes that can accommodate this many guests)
    if params[:max_capacity].present? && params[:max_capacity].to_i > 0
      @homes = @homes.where("num_guests >= ?", params[:max_capacity].to_i)
    end

    # Sorting
    case params[:sort_by]
    when "newest"
      @homes = @homes.order(date_posted: :desc)
    when "oldest"
      @homes = @homes.order(date_posted: :asc)
    when "price_low"
      @homes = @homes.order(price_per_night: :asc)
    when "price_high"
      @homes = @homes.order(price_per_night: :desc)
    else
      @homes = @homes.order(date_posted: :desc) # Default sort
    end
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
    rescue ActiveRecord::RecordNotFound
      redirect_to homes_path, alert: "Home not found."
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
