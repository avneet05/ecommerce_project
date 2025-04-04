class Payment < ApplicationRecord
  belongs_to :order

  enum status: { pending: 'Pending', completed: 'Completed' }
end
