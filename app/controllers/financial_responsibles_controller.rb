class FinancialResponsiblesController < ApplicationController
  before_action :set_responsible, only: [:show, :list_payment_plans, :list_charges]

  def create
    @responsible = FinancialResponsible.new(responsible_params)

    if @responsible.save
      render json: FinancialResponsibleBlueprint.render(@responsible), status: :created
    else
      render json: @responsible.errors, status: :unprocessable_content
    end
  end

  def show
    render json: FinancialResponsibleBlueprint.render(@responsible)
  end

  def list_payment_plans
    plans = @responsible.payment_plans

    render json: PaymentPlanBlueprint.render(plans)
  end

  def list_charges
    charges = @responsible.charges

    render json: ChargeBlueprint.render(charges)
  end

  private

  def set_responsible
    @responsible = FinancialResponsible.find(params[:id])
  end

  def responsible_params
    params.require(:financial_responsible).permit(:name, :cpf_cnpj)
  end
end