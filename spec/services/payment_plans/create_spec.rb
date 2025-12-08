require 'rails_helper'

RSpec.describe PaymentPlans::Create do
  describe '.call' do
    let(:responsible) { create(:financial_responsible) }
    let(:cost_center) { create(:cost_center) }
    
    context 'with valid params' do
      let(:params) do
        {
          responsavel_id: responsible.id,
          centro_de_custo: cost_center.id,
          cobrancas: [
            { valor: 100.00, data_vencimento: '2025-10-10', metodo_pagamento: 'BOLETO' },
            { valor: 200.00, data_vencimento: '2025-11-10', metodo_pagamento: 'PIX' }
          ]
        }
      end

      it 'creates a payment plan with charges' do
        result = described_class.call(params)

        expect(result.success?).to be true
        expect(result.payload).to be_persisted
        expect(result.payload.charges.count).to eq(2)
        expect(result.payload.total_amount).to eq(300.00)
      end
    end

    context 'with invalid params' do
      let(:params) do
        {
          responsavel_id: responsible.id,
          centro_de_custo: nil,
          cobrancas: []
        }
      end

      it 'returns failure' do
        result = described_class.call(params)

        expect(result.success?).to be false
        expect(result.errors[:cost_center]).to be_present
      end
    end
  end
end