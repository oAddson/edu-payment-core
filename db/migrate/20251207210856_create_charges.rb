class CreateCharges < ActiveRecord::Migration[8.1]
  def change
    create_table :charges do |t|
      t.references :payment_plan, null: false, foreign_key: true
      t.decimal :amount, precision: 10, scale: 2
      t.date :due_date
      t.integer :payment_method
      t.integer :status
      t.string :payment_code

      t.timestamps
    end
  end
end
