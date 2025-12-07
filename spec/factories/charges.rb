FactoryBot.define do
  factory :charge do
    payment_plan
    amount { Faker::Number.decimal(l_digits: 3, r_digits: 2) }
    due_date { Faker::Date.forward(days: 30) }
    payment_method { 'boleto' } 
    status { 'emitida' }
  end
end
