class Current < ActiveSupport::CurrentAttributes
  attribute :session, :customer, :admin_user
end
