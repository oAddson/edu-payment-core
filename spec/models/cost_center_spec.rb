require 'rails_helper'

RSpec.describe CostCenter, type: :model do
  describe 'Validations' do
    subject { build(:cost_center) }

    it 'is valid with valid attributes' do
      expect(subject).to be_valid
    end

    it 'is invalid without a description' do
      subject.description = nil
      expect(subject).not_to be_valid
      expect(subject.errors[:description]).to include("can't be blank")
    end

    it 'is invalid with a duplicate description' do
      create(:cost_center, description: 'MATRICULA')
      duplicate = build(:cost_center, description: 'MATRICULA')

      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:description]).to include("has already been taken")
    end
  end

  describe 'Associations' do
    it 'has many payment_plans' do
      association = described_class.reflect_on_association(:payment_plans)
      expect(association.macro).to eq :has_many
    end

    it 'restricts deletion if payment_plans exist' do
      association = described_class.reflect_on_association(:payment_plans)
      expect(association.options[:dependent]).to eq :restrict_with_error
    end
  end
end
