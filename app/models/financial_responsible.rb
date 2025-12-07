class FinancialResponsible < ApplicationRecord
  validates :name, presence: true
  validates :cpf_cnpj, presence: true, uniqueness: true

  has_many :payment_plans, dependent: :destroy
end
