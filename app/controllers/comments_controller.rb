class CommentsController < ApplicationController
  def create
    @comment = Comment.new(comment_params)
    if @comment.save
      # 保存されたら、そのプロトタイプの詳細ページにリダイレクト
      redirect_to prototype_path(@comment.prototype)
    else
      # 保存されなかったら、詳細ページを再表示（render）
      # ※renderを使う場合、詳細画面で必要な @prototype 変数も定義し直す必要があります
      @prototype = Prototype.find(params[:prototype_id])
      @comments = @prototype.comments.includes(:user)
      render "prototypes/show", status: :unprocessable_entity
    end
  end

  private

  def comment_params
    # contentを受け取り、user_idとprototype_idを合体させる
    params.require(:comment).permit(:content).merge(user_id: current_user.id, prototype_id: params[:prototype_id])
  end
end
