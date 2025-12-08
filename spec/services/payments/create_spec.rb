require 'rails_helper'

RSpec.describe Payments::Create do
  describe '.call' do
    let(:charge) { create(:charge, amount: 100.00, status: :emitida) }

    context 'with full payment' do
      let(:params) { { valor: 100.00, dataPagamento: Date.current } }

      it 'creates payment and updates charge status' do
        result = described_class.call(charge.id, params)

        expect(result.success?).to be true
        expect(result.payload).to be_persisted
        expect(charge.reload.paga?).to be true
      end
    end

    context 'with partial payment' do
      let(:params) { { valor: 50.00 } }

      it 'creates payment but keeps charge as emitted' do
        result = described_class.call(charge.id, params)

        expect(result.success?).to be true
        expect(charge.reload.emitida?).to be true
      end
    end

    context 'when charge is cancelled' do
      let(:cancelled_charge) { create(:charge, status: :cancelada) }
      
      it 'fails to pay' do
        result = described_class.call(cancelled_charge.id, { valor: 10.00 })
        
        expect(result.success?).to be false
        expect(result.errors[:base]).to include("Cannot pay a cancelled charge")
      end
    end
  end
end