class RegistrationController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new
    @user.email = params[:user][:email]
    @user.password = params[:user][:password]
    if @user.save
      session[:user_id] = @user.id
      redirect_to root_path, notice: "Successfully signed up."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @users = User.all
  end
end