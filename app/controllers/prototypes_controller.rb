class PrototypesController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]

  def index
    @prototypes = Prototype.all
  end

  def new
    @prototype = Prototype.new
  end

  def create
    @prototype = Prototype.new(prototype_params)
    if @prototype.save
      redirect_to root_path # 保存できたらトップへ
    else
      render :new, status: :unprocessable_entity # 保存できなければ投稿画面を再表示
    end
  end

  def destroy
    prototype = Prototype.find(params[:id])
    # 2. ログインしている、かつ投稿者本人であるかチェック
    if user_signed_in? && current_user.id == prototype.user_id
      prototype.destroy
      redirect_to root_path
    else
      # ログインしていない、または本人でない場合はトップやログイン画面へ
      redirect_to root_path
    end
  end

  def show
    @prototype = Prototype.find(params[:id])
    # コメント投稿フォーム用の空のインスタンス変数を定義
    @comment = Comment.new
    @comments = @prototype.comments.includes(:user)
  end
  
  def edit
    @prototype = Prototype.find(params[:id])
    unless user_signed_in? && current_user.id == @prototype.user_id
      redirect_to root_path
    end
  end

  def update
    @prototype = Prototype.find(params[:id])
    if @prototype.update(prototype_params)
      # 成功したら詳細ページへ
      redirect_to prototype_path(@prototype)
    else
      # 失敗したら編集ページ（edit）を再表示
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    # 削除したいデータを1件取得
    @prototype = Prototype.find(params[:id])
    # データベースから削除
    @prototype.destroy
    # トップページへ戻る
    redirect_to root_path
  end


  private

  def prototype_params
    params.require(:prototype).permit(:title, :catch_copy, :concept, :image).merge(user_id: current_user.id)
  end
end
