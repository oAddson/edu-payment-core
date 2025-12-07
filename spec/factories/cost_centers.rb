FactoryBot.define do
  factory :cost_center do
    sequence(:description) { |n| "Cost Center #{n}" }
  end
end
