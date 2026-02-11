module Admin
  class UsersController < ApplicationController
    before_action :authenticate_admin!

    def index
      @users = User.order(:username)
    end

    def toggle_access
      @user = User.find(params[:id])
      @user.update(workshop_access: !@user.workshop_access)
      redirect_to admin_users_path, notice: "Access updated for #{@user.username}."
    end

    private

    def authenticate_admin!
      redirect_to root_path, alert: "Not authorized." unless current_user&.admin?
    end
  end
end
