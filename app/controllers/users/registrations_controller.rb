class Users::RegistrationsController < Devise::RegistrationsController
  def new
    super
  end

  def create
    super do |user|
      flash[:notice] = 'Welcome Aboard!'
      return redirect_to root_path
    end
  end

  def edit
    super
  end

  def update
    if account_update_params[:password].blank? && account_update_params[:password_confirmation].blank?
      account_update_params.delete(:password)
      account_update_params.delete(:password_confirmation)
      resource.update_without_password(account_update_params)
      redirect_to_after_update_path_for(resource)
    else
      resource.update_with_password(account_update_params)
      redirect_to_after_update_path_for(resource)
    end
  end

  def destroy
    resource.destroy
    Devise.sign_out_all_scopes ? sign_out : sign_out(resource_name)
    flash[:notice] = 'Your account has been deleted.'
    redirect_to root_path
  end

  private
    def account_update_params
      params.require(:user).permit(:email, :password, :password_confirmation, :name)
    end

    def redirect_to_after_update_path_for(resource)
      flash[:notice] = 'Profile updated successfully'
      redirect_to after_update_path_for(resource)
    end
end
