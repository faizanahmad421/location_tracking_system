class Users::SessionsController < Devise::SessionsController
  def new
    super
  end

  def create
    super do |user|
      flash[:notice] = "Welcome back, #{user.name}!"
      return redirect_to root_path
    end
  end

  def destroy
    if current_user
      sign_out(current_user)
      flash[:notice] = 'Logged out successfully!'
      redirect_to new_user_session_path
    else
      flash[:notice] = 'No active session'
      redirect_to root_path
    end
  end
end
