require 'rails_helper'

RSpec.describe "Payments", type: :request do
  let(:charge) { create(:charge, amount: 200.00) }

  describe "POST /charges/:id/payments" do
    context "with valid parameters" do
      it "registers a payment" do
        params = { valor: 200.00, dataPagamento: "2025-12-25" }

        expect {
          post "/charges/#{charge.id}/payments", params: params
        }.to change(Payment, :count).by(1)

        expect(response).to have_http_status(:created)
        expect(charge.reload.paga?).to be true
      end
    end

    context "with invalid parameters (cancelled charge)" do
      it "returns error" do
        charge.update(status: :cancelada)
        
        post "/charges/#{charge.id}/payments", params: { valor: 200.00 }

        expect(response).to have_http_status(:unprocessable_content)
        json = JSON.parse(response.body)
        expect(json['base']).to include("Cannot pay a cancelled charge")
      end
    end

    context "charge not found" do
      it "returns 404" do
        post "/charges/0/payments", params: { valor: 10.00 }
        expect(response).to have_http_status(:not_found)
      end
    end
  end
end