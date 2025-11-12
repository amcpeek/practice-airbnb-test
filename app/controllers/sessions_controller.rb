class SessionsController < ApplicationController
  def new
    # Show login form
  end

  def create
    # Simple email-based login
    user = User.find_by(email: params[:email])

    if user
      session[:user_id] = user.id
      redirect_to root_path, notice: "Logged in successfully!"
    else
      flash.now[:alert] = "User not found with that email."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "Logged out successfully!"
  end
end
