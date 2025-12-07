class CreatePaymentPlans < ActiveRecord::Migration[8.1]
  def change
    create_table :payment_plans do |t|
      t.references :financial_responsible, null: false, foreign_key: true
      t.references :cost_center, null: false, foreign_key: true

      t.timestamps
    end
  end
end
