require 'rails_helper'

RSpec.describe CostCenter, type: :model do
  describe 'Validations' do
    subject { FactoryBot.build(:cost_center) }

    it 'is valid with valid attributes' do
      expect(subject).to be_valid
    end

    it 'is invalid without a description' do
      subject.description = nil
      expect(subject).not_to be_valid
      expect(subject.errors[:description]).to include("can't be blank")
    end

    it 'is invalid with a duplicate description' do
      FactoryBot.create(:cost_center, description: 'MATRICULA')
      duplicate = FactoryBot.build(:cost_center, description: 'MATRICULA')

      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:description]).to include("has already been taken")
    end
  end
end
