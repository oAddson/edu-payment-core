# frozen_string_literal: true

module Types
  class MutationType < Types::BaseObject
    field :create_payment_plan, mutation: Mutations::CreatePaymentPlan
    field :register_payment, mutation: Mutations::RegisterPayment
  end
end
