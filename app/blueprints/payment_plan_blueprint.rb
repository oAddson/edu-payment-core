class PaymentPlanBlueprint < Blueprinter::Base
  identifier :id
  field :total_amount

  association :financial_responsible, blueprint: FinancialResponsibleBlueprint
  association :cost_center, blueprint: CostCenterBlueprint
  association :charges, blueprint: ChargeBlueprint
end