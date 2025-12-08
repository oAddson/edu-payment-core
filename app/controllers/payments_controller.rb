class PaymentsController < ApplicationController
  def create
    service = Payments::Create.call(params[:charge_id], payment_params)

    if service.success?
      render json: PaymentBlueprint.render(service.payload), status: :created
    else
      status = service.errors.key?(:charge) ? :not_found : :unprocessable_content
      render json: service.errors, status: status
    end
  end

  private

  def payment_params
    params.permit(:valor, :amount, :data_pagamento, :payment_date)
  end
end