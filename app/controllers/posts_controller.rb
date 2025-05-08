class PostsController < ApplicationController
  before_action :set_post, only: [:edit, :update, :destroy]

  def index
    @posts = Post.all
    @post = Post.new
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    if @post.save
      redirect_to root_path, notice: "TODOを追加しました"
    else
      @posts = Post.all
      render :index
    end
  end

  def edit
    # @postはset_postメソッドで設定されている
  end

  def update
    if @post.update(post_params)
      redirect_to root_path, notice: "TODOを更新しました"
    else
      render :edit
    end
  end

  def destroy
    @post.destroy
    redirect_to root_path, notice: "TODOを削除しました"
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :content)
  end
end
