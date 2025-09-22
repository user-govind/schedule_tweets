class PasswordController < ApplicationController
  def new

  end

  def create
    @user = User.find_by(email: params[:email])
    if @user.nil?
      flash[:alert] = "email not found"
      render :new , status: :unprocessable_entity
    else
      #send email
      PasswordMailler.with(user: @user).reset.deliver_later
      redirect_to root_path, notice: "We have sent you an reset link on this email #{@user.email}"
    end
  end
end