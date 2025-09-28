class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception

  helper_method :current_user, :user_signed_in?

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def user_signed_in?
    !!current_user
  end

  def authenticate_user!
    redirect_to new_user_session_path, alert: 'You must sign in' unless user_signed_in?
  end

  def require_admin!
    redirect_to root_path, alert: 'Access denied' unless user_signed_in? && current_user.admin?
  end
end
