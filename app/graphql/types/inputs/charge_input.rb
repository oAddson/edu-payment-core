module Types
  module Inputs
    class ChargeInput < Types::BaseInputObject
      description "Dados para criar uma cobrança"
      
      argument :valor, Float, required: true
      argument :data_vencimento, GraphQL::Types::ISO8601Date, required: true
      argument :metodo_pagamento, String, required: true
    end
  end
end