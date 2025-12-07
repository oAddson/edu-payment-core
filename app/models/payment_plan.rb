class PaymentPlan < ApplicationRecord
  belongs_to :financial_responsible
  belongs_to :cost_center
end
