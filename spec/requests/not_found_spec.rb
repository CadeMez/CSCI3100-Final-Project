require "rails_helper"

RSpec.describe "Not found responses", type: :request do
  include Devise::Test::IntegrationHelpers

  it "renders the public 404 page without the application layout" do
    sign_in FactoryBot.create(:user)

    get workspace_path(id: "missing")

    expect(response).to have_http_status(:not_found)
    expect(response.body).to include("The page you were looking for doesn't exist (404)")
    expect(response.body).not_to include("Dashboard")
  end
end
