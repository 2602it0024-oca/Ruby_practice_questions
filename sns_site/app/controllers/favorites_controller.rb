class FavoritesController < ApplicationController
  before_action :require_login

  def create
    post = Post.find(params[:post_id])

    current_user.favorites.find_or_create_by!(post_id: post.id)

    redirect_to post_path(post), status: :see_other
  end

  def destroy
    favorite = current_user.favorites.find(params[:id])
    post = favorite.post

    favorite.destroy!

    redirect_to post_path(post), status: :see_other
  end

  private

  def require_login
    redirect_to root_path unless user_signed_in?
  end
end