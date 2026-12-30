class ApplicationController < ActionController::Base
  include Pundit::Authorization

  def pundit_user
    current_therapist
  end

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  private 

  def user_not_authorized
    redirect_to root_url, alert: "Vous n'êtes pas autorisé à accéder à cette page."
  end

end
