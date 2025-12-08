module Types
  class PaymentPlanType < Types::BaseObject
    field :id, ID, null: false
    field :total_amount, Float, null: false
    
    field :financial_responsible, Types::FinancialResponsibleType, null: false
    field :cost_center, Types::CostCenterType, null: false
    field :charges, [Types::ChargeType], null: true

    def total_amount
      object.total_amount.to_f
    end
  end
end