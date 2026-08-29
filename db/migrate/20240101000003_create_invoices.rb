class CreateInvoices < ActiveRecord::Migration[7.1]
  def change
    create_table :invoices do |t|
      t.references :user, null: false, foreign_key: true
      t.references :client, foreign_key: true
      t.string :invoice_number, null: false
      t.date :issue_date, null: false
      t.date :due_date, null: false
      t.integer :status, null: false, default: 0
      t.text :notes
      t.integer :total_cents, null: false, default: 0
      t.timestamps
    end

    add_index :invoices, [:user_id, :invoice_number], unique: true
    add_index :invoices, :status
  end
end
