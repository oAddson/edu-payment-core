module Mutations
  class RegisterPayment < BaseMutation
    field :payment, Types::PaymentType, null: true
    field :errors, [String], null: true

    argument :charge_id, ID, required: true
    argument :valor, Float, required: true
    argument :data_pagamento, GraphQL::Types::ISO8601Date, required: false

    def resolve(charge_id:, valor:, data_pagamento: nil)
      params = {
        valor: valor,
        data_pagamento: data_pagamento
      }

      service = Payments::Create.call(charge_id, params)

      if service.success?
        {
          payment: service.payload,
          errors: []
        }
      else
        {
          payment: nil,
          errors: service.errors.is_a?(Hash) ? service.errors.values.flatten : service.errors
        }
      end
    end
  end
end