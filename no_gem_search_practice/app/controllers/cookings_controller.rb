class CookingsController < ApplicationController
  before_action :authenticate_user!

  def index
    @title = params[:title].to_s
    @genre_id = params[:genre_id].to_s

    @cookings = Cooking.includes(:genre).all

    if @title.present?
      keyword = Cooking.sanitize_sql_like(@title)
      @cookings = @cookings.where("title LIKE ?", "%#{keyword}%")
    end

    if @genre_id.present?
      @cookings = @cookings.where(genre_id: @genre_id)
    end
  end

  def show
    @cooking = Cooking.find(params[:id])
  end

  def new
    @cooking = current_user.cookings.build
  end

  def create
    @cooking = current_user.cookings.build(cooking_params)

    if @cooking.save
      redirect_to cooking_path(@cooking)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @cooking = current_user.cookings.find(params[:id])
  end

  def update
    @cooking = current_user.cookings.find(params[:id])

    if @cooking.update(cooking_params)
      redirect_to cooking_path(@cooking)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @cooking = current_user.cookings.find(params[:id])
    @cooking.destroy!

    redirect_to cookings_path, status: :see_other
  end

  private

  def cooking_params
    params.require(:cooking).permit(:title, :content, :genre_id)
  end
end