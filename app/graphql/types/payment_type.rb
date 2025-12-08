module Types
  class PaymentType < Types::BaseObject
    field :id, ID, null: false
    field :amount, Float, null: false
    field :payment_date, GraphQL::Types::ISO8601Date, null: false
    field :charge_id, ID, null: false
  end
end