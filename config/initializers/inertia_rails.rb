InertiaRails.configure do |config|
  # Always include an `errors` hash in responses (Inertia 4.0 default; opting in
  # now also powers useForm error handling on the client).
  config.always_include_errors_hash = true
end
