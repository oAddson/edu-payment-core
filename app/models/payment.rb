class Payment < ApplicationRecord
  belongs_to :charge

  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :payment_date, presence: true
  
  validate :charge_cannot_be_cancelled

  after_create :update_charge_status

  private

  def charge_cannot_be_cancelled
    if charge&.cancelada?
      errors.add(:base, "Cannot pay a cancelled charge")
    end
  end

  def update_charge_status
    total_paid = charge.payments.sum(:amount)

    if total_paid >= charge.amount
      charge.update!(status: :paga)
    end
  end
end
