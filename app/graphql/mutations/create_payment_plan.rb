module Mutations
  class CreatePaymentPlan < BaseMutation
    # Define o retorno
    field :payment_plan, Types::PaymentPlanType, null: true
    field :errors, [String], null: true

    argument :responsavel_id, ID, required: true
    argument :centro_de_custo_id, ID, required: true
    
    argument :cobrancas, [Types::Inputs::ChargeInput], required: true

    def resolve(responsavel_id:, centro_de_custo_id:, cobrancas:)
      params = {
        responsavel_id: responsavel_id,
        centro_de_custo: centro_de_custo_id,
        cobrancas: cobrancas.map(&:to_h)
      }

      service = PaymentPlans::Create.call(params)

      if service.success?
        {
          payment_plan: service.payload,
          errors: []
        }
      else
        {
          payment_plan: nil,
          errors: service.errors.full_messages
        }
      end
    end
  end
end