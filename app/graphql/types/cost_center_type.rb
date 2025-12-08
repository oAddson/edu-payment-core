module Types
  class CostCenterType < Types::BaseObject
    field :id, ID, null: false
    field :description, String, null: false
  end
end