class Charge < ApplicationRecord
  belongs_to :payment_plan
  has_many :payments, dependent: :destroy

  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :due_date, presence: true
  validates :payment_method, presence: true
  validates :status, presence: true
  validates :payment_code, presence: true

  enum :payment_method, { boleto: 0, pix: 1 }
  enum :status, { emitida: 0, paga: 1, cancelada: 2 }, default: :emitida

  before_validation :generate_payment_code, on: :create

  private

  def generate_payment_code
    self.payment_code ||= SecureRandom.alphanumeric(20).upcase
  end
end
