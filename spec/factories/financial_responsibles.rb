FactoryBot.define do
  factory :financial_responsible do
    name { Faker::Name.name }
    cpf_cnpj { Faker::IdNumber.brazilian_citizen_number }
  end
end
