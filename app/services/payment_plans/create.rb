module PaymentPlans
  class Create < ApplicationService
    def initialize(params)
      @params = params
    end

    def call
      ActiveRecord::Base.transaction do
        plan = build_plan
        
        if plan.save
          success(plan)
        else
          failure(plan.errors)
        end
      end
    rescue ActiveRecord::RecordInvalid => e
      failure(e.record.errors)
    rescue StandardError => e
      failure({ base: e.message })
    end

    private

    attr_reader :params

    def build_plan
      PaymentPlan.new(
        financial_responsible_id: params[:responsavelId],
        cost_center_id: params[:centroDeCusto],
        charges_attributes: build_charges_attributes
      )
    end

    def build_charges_attributes
      return [] unless params[:cobrancas].is_a?(Array)

      params[:cobrancas].map do |cobranca|
        {
          amount: cobranca[:valor],
          due_date: cobranca[:dataVencimento],
          payment_method: cobranca[:metodoPagamento]&.downcase,
          status: :emitida
        }
      end
    end
  end
end