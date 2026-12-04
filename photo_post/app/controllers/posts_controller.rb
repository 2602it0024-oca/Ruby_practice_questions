class PostsController < ApplicationController
  before_action :authenticate_user!

  def index
    @posts = Post.all
  end

  def show
    @post = Post.find(params[:id])
  end

  def new
    @post = current_user.posts.build
  end

  def create
    @post = current_user.posts.build(post_params)

    if @post.save
      redirect_to posts_path, notice: "投稿しました"
    else
      render :new, status: :unprocessable_entity
    end
  end


  def edit
  @post = current_user.posts.find(params[:id])
end

def update
  @post = current_user.posts.find(params[:id])

  if @post.update(post_params)
    redirect_to post_path(@post), notice: "投稿しました"
  else
    render :edit, status: :unprocessable_entity
  end
end

def destroy
  @post = current_user.posts.find(params[:id])
  @post.destroy!

  redirect_to posts_path, status: :see_other
end

  private

  

  def post_params
    params.require(:post).permit(:title, :content, :image)
  end
end