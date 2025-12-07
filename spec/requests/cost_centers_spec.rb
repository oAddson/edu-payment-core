require 'rails_helper'

RSpec.describe "CostCenters", type: :request do
  describe "GET /cost_centers" do
    it "returns a list of cost centers" do
      create_list(:cost_center, 3)
      get "/cost_centers"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json.size).to eq(3) 
    end
  end

  describe "POST /cost_centers" do
    context "with valid parameters" do
      it "creates a new cost center" do
        cost_center_params = { cost_center: { description: "TRANSPORTE_TESTE" } }

        expect {
          post "/cost_centers", params: cost_center_params
        }.to change(CostCenter, :count).by(1)

        expect(response).to have_http_status(:created)
      end
    end

    context "with invalid parameters" do
      it "returns unprocessable content" do
        post "/cost_centers", params: { cost_center: { description: "" } }

        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end
end