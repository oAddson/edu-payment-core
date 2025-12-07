class PaymentPlan < ApplicationRecord
  belongs_to :financial_responsible
  belongs_to :cost_center

  has_many :charges, dependent: :destroy
  accepts_nested_attributes_for :charges, allow_destroy: true

  def total_amount
    charges.sum(:amount)
  end
end
