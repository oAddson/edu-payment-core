require 'rails_helper'

RSpec.describe Charge, type: :model do
  describe 'Validations' do
    subject { FactoryBot.build(:charge) }

    it 'is valid with valid attributes' do
      expect(subject).to be_valid
    end

    it 'is invalid without an amount' do
      subject.amount = nil
      expect(subject).not_to be_valid
      expect(subject.errors[:amount]).to include("can't be blank")
    end

    it 'is invalid without a due_date' do
      subject.due_date = nil
      expect(subject).not_to be_valid
      expect(subject.errors[:due_date]).to include("can't be blank")
    end
  end

  describe 'Associations' do
    it 'belongs to a payment_plan' do
      association = described_class.reflect_on_association(:payment_plan)
      expect(association.macro).to eq :belongs_to
    end
  end

  describe 'Enums' do
    it 'defines payment_methods correctly' do
      is_expected.to define_enum_for(:payment_method).with_values(boleto: 0, pix: 1)
    end

    it 'defines status correctly' do
      is_expected.to define_enum_for(:status).with_values(emitida: 0, paga: 1, cancelada: 2)
    end
  end

  describe 'Callbacks' do
    it 'generates a payment_code before validation' do
      charge = FactoryBot.build(:charge, payment_code: nil)
      charge.valid? # Dispara os callbacks de validação
      expect(charge.payment_code).to be_present
    end
  end
end
