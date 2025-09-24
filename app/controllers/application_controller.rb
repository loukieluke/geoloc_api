class ApplicationController < ActionController::API
    before_action :check_api_key

    private

    def check_api_key
        expected = ENV["API_KEY"] || "secret123"
        provided = request.headers["Authorization"]

        render json: { error: "Unauthorized" }, status: :Unauthorized unless provided == "Bearer #{expected}"
    end
end
