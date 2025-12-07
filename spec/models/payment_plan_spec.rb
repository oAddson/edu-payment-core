require 'rails_helper'

RSpec.describe PaymentPlan, type: :model do
  describe 'Associations' do
    subject { FactoryBot.build(:payment_plan) }

    it 'is valid with valid attributes' do
      expect(subject).to be_valid
    end

    it 'belongs to a financial_responsible' do
      association = described_class.reflect_on_association(:financial_responsible)
      expect(association.macro).to eq :belongs_to
    end

    it 'belongs to a cost_center' do
      association = described_class.reflect_on_association(:cost_center)
      expect(association.macro).to eq :belongs_to
    end

    it 'is invalid without a financial_responsible' do
      subject.financial_responsible = nil
      expect(subject).not_to be_valid
      expect(subject.errors[:financial_responsible]).to include("must exist") # Mensagem padrão do Rails 5+
    end

    it 'is invalid without a cost_center' do
      subject.cost_center = nil
      expect(subject).not_to be_valid
      expect(subject.errors[:cost_center]).to include("must exist")
    end
  end
end