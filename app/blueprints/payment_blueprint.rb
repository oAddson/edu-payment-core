class PaymentBlueprint < Blueprinter::Base
  identifier :id
  fields :amount, :payment_date, :charge_id
end