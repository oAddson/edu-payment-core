require 'rails_helper'

RSpec.describe "FinancialResponsibles", type: :request do
  describe "POST /financial_responsibles" do
    it "creates a new responsible" do
      params = { financial_responsible: { name: "João Silva", cpf_cnpj: "12345678900" } }
      
      expect {
        post "/financial_responsibles", params: params
      }.to change(FinancialResponsible, :count).by(1)

      expect(response).to have_http_status(:created)
      json = JSON.parse(response.body)
      expect(json['name']).to eq("João Silva")
    end

    it "returns error for invalid data" do
      post "/financial_responsibles", params: { financial_responsible: { name: "" } }
      expect(response).to have_http_status(:unprocessable_content)
    end
  end

  describe "GET /financial_responsibles/:id/payment_plans" do
    it "lists plans for the responsible" do
      # Cria o responsável e 2 planos para ele
      responsible = create(:financial_responsible)
      create_list(:payment_plan, 2, financial_responsible: responsible)
      
      # Cria um plano de OUTRA pessoa (não deve aparecer)
      create(:payment_plan)

      get "/financial_responsibles/#{responsible.id}/payment_plans"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json.size).to eq(2)
    end
  end

  describe "GET /financial_responsibles/:id/charges with filters" do
    it "filters by status" do
      responsible = create(:financial_responsible)
      plan = create(:payment_plan, financial_responsible: responsible)
      
      create(:charge, payment_plan: plan, status: :paga)
      create(:charge, payment_plan: plan, status: :emitida)

      # Busca apenas as pagas
      get "/financial_responsibles/#{responsible.id}/charges?status=paga"

      json = JSON.parse(response.body)
      expect(json.size).to eq(1)
      expect(json.first['status']).to eq('paga')
    end
  end

  describe "GET /financial_responsibles/:id/charges" do
    it "lists charges for the responsible" do
      responsible = create(:financial_responsible)
      plan = create(:payment_plan, financial_responsible: responsible)
      # Cria 3 cobranças neste plano
      create_list(:charge, 3, payment_plan: plan)

      get "/financial_responsibles/#{responsible.id}/charges"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json.size).to eq(3)
    end
  end
end