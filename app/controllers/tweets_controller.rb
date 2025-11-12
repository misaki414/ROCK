class TweetsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create, :edit, :update, :destroy]
  before_action :set_tweet, only: [:show, :edit, :update, :destroy]
  
  def index
      if params[:search] == nil
        @tweets = Tweet.all
      elsif params[:search] == ''
        @tweets= Tweet.all
      else
        search = params[:search]
        @tweets = Tweet.where("content LIKE ? OR artist LIKE ? OR song LIKE ?" , "%#{search}%","%#{search}%","%#{search}%")
      end
  end

  def new
    @tweet = Tweet.new
  end

  def create
    tweet = Tweet.new(tweet_params)
     tweet.user_id = current_user.id
    if tweet.save!
      redirect_to :action => "index"
    else
      redirect_to :action => "new"
    end
  end

  def show
  @tweet = Tweet.find(params[:id])
  @comments = @tweet.comments
  @comment = Comment.new
  end

  def edit
  end

  def update
    if @tweet.update(tweet_params)
      redirect_to @tweet, notice: "ツイートを更新しました！"
    else
      render :edit, alert: "更新に失敗しました。"
    end
  end

  def tweet_params
    params.require(:tweet).permit(:artist, :song, :image)
  end

  def destroy
    @tweet.destroy
    redirect_to tweets_path, notice: "ツイートを削除しました。"
  end

  private

  def set_tweet
  @tweet = Tweet.find(params[:id])
  end

end

