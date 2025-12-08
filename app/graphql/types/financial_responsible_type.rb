module Types
  class FinancialResponsibleType < Types::BaseObject
    field :id, ID, null: false
    field :name, String, null: false
    field :cpf_cnpj, String, null: false
    
    field :payment_plans, [Types::PaymentPlanType], null: true
    field :charges, [Types::ChargeType], null: true
  end
end