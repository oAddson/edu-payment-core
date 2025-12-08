class CostCenterBlueprint < Blueprinter::Base
  transform LowerCamelTransformer

  identifier :id
  fields :description
end