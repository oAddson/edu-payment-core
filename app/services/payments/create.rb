module Payments
  class Create < ApplicationService
    def initialize(charge_id, params)
      @charge_id = charge_id
      @params = params
    end

    def call
      charge = Charge.find(@charge_id)
      
      payment = charge.payments.build(payment_params)

      if payment.save
        success(payment)
      else
        failure(payment.errors)
      end
    rescue ActiveRecord::RecordNotFound
      failure({ charge: "not found" })
    rescue StandardError => e
      failure({ base: e.message })
    end

    private

    def payment_params
      {
        amount: @params[:valor] || @params[:amount],
        payment_date: @params[:dataPagamento] || @params[:payment_date] || Date.current
      }
    end
  end
end