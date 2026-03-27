class ApplicationController < ActionController::API
  before_action :authenticate

  private

  # API Key Authentication
  def authenticate
    api_key = request.headers["X-API-KEY"]

    return if api_key == ENV["API_KEY"]

    render json: { error: "Unauthorized" }, status: :unauthorized
  end

  # Success response
  def render_success(data, status = :ok)
    render json: { data: data }, status: status
  end

  # Error response
  def render_error(message, status = :unprocessable_entity)
    render json: { error: message }, status: status
  end
end