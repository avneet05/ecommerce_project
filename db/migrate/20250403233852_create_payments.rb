class CreatePayments < ActiveRecord::Migration[8.0]
  def change
    create_enum :payment_status, %w[pending completed]  # Define ENUM type

    create_table :payments do |t|
      t.references :order, null: false, foreign_key: true
      t.string :payment_method, null: false
      t.enum :status, enum_type: :payment_status, null: false  # Correct ENUM usage

      t.timestamps
    end
  end
end

