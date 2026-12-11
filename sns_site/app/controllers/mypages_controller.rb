class MypagesController < ApplicationController
  before_action :require_login

  def show
    @user = current_user
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user

    if @user.update(user_params)
      redirect_to mypage_path(@user)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def require_login
    redirect_to root_path unless user_signed_in?
  end

  def user_params
    params.require(:user).permit(:name, :content)
  end
end