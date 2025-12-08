class Payment < ApplicationRecord
  belongs_to :charge

  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :payment_date, presence: true

  validate :charge_cannot_be_cancelled
  validate :charge_cannot_be_paid
  validate :amount_cannot_exceed_balance

  after_create :update_charge_status

  private

  def charge_cannot_be_cancelled
    if charge&.cancelada?
      errors.add(:base, "Cannot pay a cancelled charge")
    end
  end

  def charge_cannot_be_paid
    if charge&.paga?
      errors.add(:base, "Charge is already fully paid")
    end
  end

  def amount_cannot_exceed_balance
    return unless charge && amount

    already_paid = charge.payments.where.not(id: id).sum(:amount)
    
    remaining_balance = charge.amount - already_paid

    if amount > remaining_balance
      errors.add(:amount, "cannot exceed remaining balance of #{remaining_balance}")
    end
  end

  def update_charge_status
    total_paid = charge.payments.sum(:amount)

    if total_paid >= charge.amount
      charge.update!(status: :paga)
    end
  end
end
