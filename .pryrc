%w[inspectable_numbers faraday httpx json yaml zinzout dotenv].each do |x|
  begin
    require x
  rescue
    puts "Couldn't load #{x}"
  end
end

require "dotenv"
Dotenv.load("env.development", ".env")

# Get an HTTP client
require "httpx/adapters/faraday"

def create_connection(url:, adapter: :httpx, user: nil, password: nil, logger: nil)
  Faraday.new(request: { params_encoder: Faraday::FlatParamsEncoder }, url: URI(url)) do |faraday|
    faraday.use Faraday::Response::RaiseError
    faraday.use Faraday::FollowRedirects::Middleware, limit: 3
    faraday.request :url_encoded
    if user
      faraday.request :authorization, :basic, user, password
    end
    faraday.request :json
    faraday.response :json
    if logger
      faraday.response :logger, logger
    end
    faraday.adapter adapter
    faraday.headers["Content-Type"] = "application/json"
  end
end
