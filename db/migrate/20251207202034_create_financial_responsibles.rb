class CreateFinancialResponsibles < ActiveRecord::Migration[8.1]
  def change
    create_table :financial_responsibles do |t|
      t.string :name
      t.string :cpf_cnpj

      t.timestamps
    end
  end
end
