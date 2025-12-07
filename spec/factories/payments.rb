FactoryBot.define do
  factory :payment do
    charge
    amount { Faker::Number.decimal(l_digits: 2, r_digits: 2) }
    payment_date { Date.current }
  end
end
