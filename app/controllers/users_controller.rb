class UsersController < ApplicationController
  before_action :set_user
  def profile
  end

  private

  def set_user
    @user = User.find(params[:id])
    @user.increment!(:views)
  end
end
