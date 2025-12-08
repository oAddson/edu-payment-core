class PaymentPlansController < ApplicationController
  def create
    service = PaymentPlans::Create.call(create_params)

    if service.success?
      render json: PaymentPlanBlueprint.render(service.payload), status: :created
    else
      render json: service.errors, status: :unprocessable_content
    end
  end

  def show
    plan = PaymentPlan.find(params[:id])
    render json: PaymentPlanBlueprint.render(plan)
  end
  
  def total
    plan = PaymentPlan.find(params[:id])
    render json: { total: plan.total_amount.to_f }
  end

  private

  def create_params
    params.permit(:responsavel_id, :centro_de_custo, cobrancas: [:valor, :data_vencimento, :metodo_pagamento])
  end
end
