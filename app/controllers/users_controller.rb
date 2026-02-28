class UsersController < ApplicationController
  def show
    # ★ここを追加：IDに基づいてユーザーを取得し、@userに代入
    @user = User.find(params[:id])
  end
end
