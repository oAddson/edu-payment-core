module Types
  class QueryType < Types::BaseObject
    include GraphQL::Types::Relay::HasNodeField
    include GraphQL::Types::Relay::HasNodesField

    field :financial_responsibles, [Types::FinancialResponsibleType], null: false do
      description "Lista todos os responsáveis financeiros"
    end

    def financial_responsibles
      FinancialResponsible.all.includes(:payment_plans, :charges) # Includes evita N+1
    end

    field :financial_responsible, Types::FinancialResponsibleType, null: true do
      argument :id, ID, required: true
    end

    def financial_responsible(id:)
      FinancialResponsible.find_by(id: id)
    end

    field :payment_plan, Types::PaymentPlanType, null: true do
      argument :id, ID, required: true
    end

    def payment_plan(id:)
      PaymentPlan.find_by(id: id)
    end

    field :cost_centers, [Types::CostCenterType], null: false

    def cost_centers
      CostCenter.all
    end
  end
end