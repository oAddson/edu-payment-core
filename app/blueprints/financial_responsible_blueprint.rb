class FinancialResponsibleBlueprint < Blueprinter::Base
  transform LowerCamelTransformer

  identifier :id
  fields :name, :cpf_cnpj
end