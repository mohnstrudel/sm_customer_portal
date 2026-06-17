class CreateAdminAndTrackingTables < ActiveRecord::Migration[8.1]
  def change
    create_table :admin_users do |t|
      t.string :email, null: false
      t.string :password_digest, null: false
      t.timestamps
    end
    add_index :admin_users, :email, unique: true

    create_table :warehouse_steps do |t|
      t.jsonb :title, null: false, default: {}
      t.jsonb :description, null: false, default: {}
      t.jsonb :eta_text, null: false, default: {}
      t.integer :position, null: false, default: 0
      t.string :visual, null: false, default: "generic"
      t.timestamps
    end
    add_index :warehouse_steps, :position

    create_table :warehouse_mappings do |t|
      t.string :storemate_warehouse_id, null: false
      t.string :storemate_warehouse_name
      t.references :warehouse_step, foreign_key: true
      t.datetime :synced_at
      t.timestamps
    end
    add_index :warehouse_mappings, :storemate_warehouse_id, unique: true
  end
end
