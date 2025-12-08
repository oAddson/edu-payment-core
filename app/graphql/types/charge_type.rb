module Types
  class ChargeType < Types::BaseObject
    field :id, ID, null: false
    field :amount, Float, null: false
    field :due_date, GraphQL::Types::ISO8601Date, null: false
    field :payment_method, String, null: false
    field :status, String, null: false
    field :payment_code, String, null: true
    
    field :is_overdue, Boolean, null: false

    def is_overdue
      object.due_date < Date.current && !object.paga? && !object.cancelada?
    end

    def status
      object.status.upcase
    end
  end
end