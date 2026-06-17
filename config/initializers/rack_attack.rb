# Abuse protection on the login / magic-link endpoints.
class Rack::Attack
  # Cap magic-link requests per IP.
  throttle("magic_link/ip", limit: 10, period: 1.minute) do |req|
    req.ip if req.post? && req.path == "/magic_link"
  end

  # Cap magic-link requests per email (slows credential enumeration).
  throttle("magic_link/email", limit: 5, period: 1.hour) do |req|
    if req.post? && req.path == "/magic_link"
      req.params["email"].to_s.strip.downcase.presence
    end
  end

  # Cap token-verification attempts per IP.
  throttle("auth/ip", limit: 30, period: 1.minute) do |req|
    req.ip if req.get? && req.path.start_with?("/auth/")
  end
end
