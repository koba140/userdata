class UsersController < ApplicationController
  def index
  end

  def new
    @user = User.new()
  end


  def create
    @user = User.new(user_params)

    if @user.save
      redirect_to success_url
    else
      puts @user.errors.full_messages   # 👈 prints in terminal
      render :new, status: :unprocessable_entity
    end
  end

  def success
  end
  def list
    @users = User.all
  end

  private

  def user_params
    params.require(:user).permit(:username, :date_of_birth, :email)
  end
end
