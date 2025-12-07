require 'rails_helper'

RSpec.describe Payment, type: :model do
  describe 'Validations' do
    subject { FactoryBot.build(:payment) }

    it { is_expected.to validate_presence_of(:amount) }
    it { is_expected.to validate_presence_of(:payment_date) }
    
    it 'does not allow payment for cancelled charges' do
      cancelled_charge = FactoryBot.create(:charge, status: :cancelada)
      payment = FactoryBot.build(:payment, charge: cancelled_charge)
      
      expect(payment).not_to be_valid
      expect(payment.errors[:base]).to include("Cannot pay a cancelled charge")
    end
  end

  describe 'Callbacks' do
    it 'updates charge status to paid when total amount is reached' do
      # Cria uma cobrança de R$ 100
      charge = FactoryBot.create(:charge, amount: 100.00, status: :emitida)
      
      # Registra um pagamento total de R$ 100
      FactoryBot.create(:payment, charge: charge, amount: 100.00)
      
      # Recarrega a cobrança do banco para ver se o status mudou
      expect(charge.reload.status).to eq 'paga'
    end

    it 'does not update charge status if payment is partial' do
      charge = FactoryBot.create(:charge, amount: 100.00, status: :emitida)
      
      # Paga só R$ 40
      FactoryBot.create(:payment, charge: charge, amount: 40.00)
      
      expect(charge.reload.status).to eq 'emitida'
    end
  end
end
