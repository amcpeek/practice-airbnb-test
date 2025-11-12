class ReviewsController < ApplicationController
  before_action :set_home
  before_action :set_review, only: %i[ update destroy ]
  before_action :authorize_author, only: %i[ update destroy ]
  before_action :require_login, only: %i[ create update destroy ]

  # POST /homes/:home_id/reviews
  def create
    @review = @home.reviews.build(review_params)
    @review.author = current_user

    respond_to do |format|
      if @review.save
        format.html { redirect_to @home, notice: "Review was successfully created." }
        format.json { render :show, status: :created, location: [ @home, @review ] }
      else
        # Set up required instance variables for the home show page
        @reviews = @home.reviews.includes(:author).order(created_at: :desc)
        format.html { render "homes/show", status: :unprocessable_entity }
        format.json { render json: @review.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /homes/:home_id/reviews/:id
  def update
    respond_to do |format|
      if @review.update(review_params)
        format.html { redirect_to @home, notice: "Review was successfully updated." }
        format.json { render :show, status: :ok, location: [ @home, @review ] }
      else
        # Set up required instance variables for the home show page
        @reviews = @home.reviews.includes(:author).order(created_at: :desc)
        format.html { render "homes/show", status: :unprocessable_entity }
        format.json { render json: @review.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /homes/:home_id/reviews/:id
  def destroy
    @review.destroy!

    respond_to do |format|
      format.html { redirect_to @home, notice: "Review was successfully deleted.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Find the parent home
    def set_home
      @home = Home.find(params.expect(:home_id))
    end

    # Find the review within the home's reviews
    def set_review
      @review = @home.reviews.find(params.expect(:id))
    end

    # Check if current user is the author of the review
    def authorize_author
      unless current_user && @review.author == current_user
        redirect_to @home, alert: "You are not authorized to perform this action."
      end
    end

    # Require user to be logged in
    def require_login
      unless logged_in?
        redirect_to login_path, alert: "You must be logged in to perform this action."
      end
    end

    # Only allow a list of trusted parameters through
    def review_params
      params.expect(review: [ :title, :stars, :description ])
    end
end
