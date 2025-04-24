class Account < ApplicationRecord
  after_create :create_tenant
  after_destroy :drop_tenant
  
  validates :name, presence: true
  validates :subdomain, presence: true, uniqueness: true, format: { with: /\A[a-z0-9]+\z/ }
  
  has_many :users, dependent: :destroy
  
  private
  
  def create_tenant
    Apartment::Tenant.create(subdomain)
  end
  
  def drop_tenant
    Apartment::Tenant.drop(subdomain)
  end
end
