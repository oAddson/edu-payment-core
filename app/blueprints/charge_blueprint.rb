class ChargeBlueprint < Blueprinter::Base
  identifier :id
  fields :amount, :due_date, :payment_method, :status, :payment_code

  # Campo calculado
  field :is_overdue do |charge|
    charge.due_date < Date.current && !charge.paga? && !charge.cancelada?
  end
end