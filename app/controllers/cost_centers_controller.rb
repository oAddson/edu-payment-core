class CostCentersController < ApplicationController
  def index
    @cost_centers = CostCenter.all
    render json: CostCenterBlueprint.render(@cost_centers)
  end

  def create
    @cost_center = CostCenter.new(cost_center_params)

    if @cost_center.save
      render json: CostCenterBlueprint.render(@cost_center), status: :created
    else
      render json: @cost_center.errors, status: :unprocessable_content
    end
  end

  private

  def cost_center_params
    params.require(:cost_center).permit(:description)
  end
end
