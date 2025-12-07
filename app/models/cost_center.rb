class CostCenter < ApplicationRecord
  validates :description, presence: true, uniqueness: { case_sensitive: false }
  
  has_many :payment_plans, dependent: :restrict_with_error
end
