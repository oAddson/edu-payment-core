class FinancialResponsible < ApplicationRecord
  validates :name, presence: true
  validates :cpf_cnpj, presence: true, uniqueness: true

  has_many :payment_plans, dependent: :destroy
  has_many :charges, through: :payment_plans
end
