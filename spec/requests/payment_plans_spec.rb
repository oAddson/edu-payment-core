require 'rails_helper'

RSpec.describe "PaymentPlans", type: :request do
  let(:responsible) { create(:financial_responsible) }
  let(:cost_center) { create(:cost_center) }

  describe "POST /payment_plans" do
    context "with valid parameters" do
      let(:valid_params) do
        {
          responsavelId: responsible.id,
          centroDeCusto: cost_center.id,
          cobrancas: [
            {
              valor: 500.00,
              dataVencimento: "2025-03-10",
              metodoPagamento: "BOLETO"
            },
            {
              valor: 500.00,
              dataVencimento: "2025-04-10",
              metodoPagamento: "PIX"
            }
          ]
        }
      end

      it "creates a new PaymentPlan with Charges" do
        expect {
          post "/payment_plans", params: valid_params
        }.to change(PaymentPlan, :count).by(1)
         .and change(Charge, :count).by(2)

        expect(response).to have_http_status(:created)
        
        json = JSON.parse(response.body)
        expect(json['id']).to be_present
        expect(json['total_amount']).to eq("1000.0") # 500 + 500
      end
    end

    context "with invalid parameters" do
      let(:invalid_params) do
        {
          responsavelId: nil, # Inválido
          centroDeCusto: cost_center.id,
          cobrancas: []
        }
      end

      it "returns unprocessable content" do
        expect {
          post "/payment_plans", params: invalid_params
        }.not_to change(PaymentPlan, :count)

        expect(response).to have_http_status(:unprocessable_content)
        
        json = JSON.parse(response.body)
        expect(json['financial_responsible']).to include("must exist")
      end
    end
  end

  describe "GET /payment_plans/:id" do
    it "returns the plan details" do
      plan = create(:payment_plan, financial_responsible: responsible, cost_center: cost_center)
      create(:charge, payment_plan: plan, amount: 100.00)

      get "/payment_plans/#{plan.id}"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      
      expect(json['id']).to eq(plan.id)

      expect(json['financial_responsible']['id']).to eq(responsible.id)
      expect(json['cost_center']['id']).to eq(cost_center.id)
      expect(json['charges'].size).to eq(1)
    end
  end

  describe "GET /payment_plans/:id/total" do
    it "returns the calculated total amount" do
      plan = create(:payment_plan)
      create(:charge, payment_plan: plan, amount: 150.50)
      create(:charge, payment_plan: plan, amount: 50.00)

      get "/payment_plans/#{plan.id}/total"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      
      expect(json['total']).to eq(200.5)
    end
  end
end