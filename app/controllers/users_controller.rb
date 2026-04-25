class UsersController < ApplicationController
  def index
  end

  def new
    @user = User
  end
  def list
  end

  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to user_created_successfully
    else
      render :new, status: :unprocessable_entity
    end
  end



  private

  def user_params
    params.require(:user).permit(:username, :date_of_birth, :email)
  end
end
