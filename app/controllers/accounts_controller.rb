class AccountsController < ApplicationController
  skip_before_action :authenticate_user!, only: [:new, :create]
  
  def new
    @account = Account.new
    @account.users.build
  end
  
  def create
    @account = Account.new(account_params)
    
    if @account.save
      # Sign in the user
      sign_in(@account.users.first)
      redirect_to root_url(subdomain: @account.subdomain)
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  private
  
  def account_params
    params.require(:account).permit(:name, :subdomain, users_attributes: [:email, :password, :password_confirmation])
  end
end
