# You can have Apartment route to the appropriate Tenant by adding some Rack middleware.
# Apartment can support many different "Elevators" that can take care of this routing to your data.
# Require the elevator you want to use, then pass an instance to Apartment in this initializer.

require 'apartment/elevators/subdomain'
# require 'apartment/elevators/domain'
# require 'apartment/elevators/first_subdomain'
# require 'apartment/elevators/host'

Apartment.configure do |config|
  # Set up your default schema search path
  config.persistent_schemas = ['shared']
  
  # Exclude models from multi-tenancy
  config.excluded_models = ['Account']
  
  # Use PostgreSQL schemas for multi-tenancy
  config.tenant_names = lambda { Account.pluck(:subdomain) }
end

# Setup a custom Tenant switching middleware
Rails.application.config.middleware.use Apartment::Elevators::Subdomain
