class CreateChatTables < ActiveRecord::Migration[8.1]
  def change
    create_table :conversations do |t|
      t.references :customer, null: false, foreign_key: true
      t.string :status, null: false, default: "active"
      t.datetime :archived_at
      t.timestamps
    end
    add_index :conversations, %i[customer_id status]
    add_index :conversations, :customer_id,
      unique: true,
      where: "status = 'active'",
      name: "index_one_active_conversation_per_customer"

    create_table :messages do |t|
      t.references :conversation, null: false, foreign_key: true
      t.string :role, null: false
      t.text :content, null: false
      t.timestamps
    end
  end
end
