class PaymentBlueprint < Blueprinter::Base
  transform LowerCamelTransformer

  identifier :id
  fields :amount, :payment_date, :charge_id
end