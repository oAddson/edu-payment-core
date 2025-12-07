FactoryBot.define do
  factory :cost_center do
    description { %w[MATRICULA MENSALIDADE MATERIAL TRANSPORTE].sample }
  end
end
