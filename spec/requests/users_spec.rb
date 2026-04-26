require 'rails_helper'

RSpec.describe "Users", type: :request do
  describe "GET /users" do
    it "routes to index" do
      get "/users"
      expect(response).to have_http_status(:ok)
    end
  end

  describe "GET /users/new" do
    it "routes to new" do
      get "/users/new"
      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /users" do
      it "creates a user" do
      expect {
        post "/users", params: {
          user: { username: "test", email: "test@test.com", date_of_birth: "2000-01-01" }
        }
      }.to change(User, :count).by(1)
      expect(response).to redirect_to(success_path)
    end
  end

  describe "Get /users/list" do
    it "routes to list" do
      get "/users/list"
      expect(response).to have_http_status(:ok)
    end
  end

  describe "Get /users/success" do
    it "routes to user created successfully page" do
      get "/users/success"
      expect(response).to have_http_status(:ok)
    end
  end
end


RSpec.describe "Users", type: :routing do
  describe "Route root" do
      it "routes to /users" do
        expect(get: "/").to route_to("users#index")
      end
    end
end
