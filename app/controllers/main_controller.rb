class MainController < ApplicationController
  def index
    if session[:user_id]
       @users = User.all
       flash.now[:notice] = "You have logged in successfully"
      else
        flash.now[:alert] = "Your password is invalid"
      end
  end
end