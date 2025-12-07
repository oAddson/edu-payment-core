require 'rails_helper'

RSpec.describe FinancialResponsible, type: :model do
  describe 'Validations' do
    subject { build(:financial_responsible) }

    it 'is valid with valid attributes' do
      expect(subject).to be_valid
    end

    it 'is invalid without a name' do
      subject.name = nil
      expect(subject).not_to be_valid
      expect(subject.errors[:name]).to include("can't be blank")
    end

    it 'is invalid without a cpf_cnpj' do
      subject.cpf_cnpj = nil
      expect(subject).not_to be_valid
      expect(subject.errors[:cpf_cnpj]).to include("can't be blank")
    end

    it 'validates uniqueness of cpf_cnpj' do
      create(:financial_responsible, cpf_cnpj: '12345678900')
      duplicate = build(:financial_responsible, cpf_cnpj: '12345678900')
      
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:cpf_cnpj]).to include("has already been taken")
    end
  end

  describe 'Associations' do
    it 'has many payment_plans' do
      association = described_class.reflect_on_association(:payment_plans)
      expect(association.macro).to eq :has_many
    end

    it 'destroys dependent payment_plans' do
      association = described_class.reflect_on_association(:payment_plans)
      expect(association.options[:dependent]).to eq :destroy
    end
  end
end