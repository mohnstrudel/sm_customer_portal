class CreateAuthTables < ActiveRecord::Migration[8.1]
  def change
    enable_extension "citext" unless extension_enabled?("citext")

    create_table :customers do |t|
      t.citext :email, null: false
      t.timestamps
    end
    add_index :customers, :email, unique: true

    create_table :magic_link_tokens do |t|
      t.references :customer, foreign_key: true
      t.string :email, null: false
      t.string :order_number, null: false
      t.string :token_digest, null: false
      t.datetime :expires_at, null: false
      t.datetime :consumed_at
      t.timestamps
    end
    add_index :magic_link_tokens, :token_digest, unique: true

    create_table :sessions do |t|
      t.references :customer, null: false, foreign_key: true
      t.string :token_digest, null: false
      t.string :user_agent
      t.string :ip
      t.datetime :last_seen_at, null: false
      t.datetime :expires_at, null: false
      t.timestamps
    end
    add_index :sessions, :token_digest, unique: true
    add_index :sessions, :expires_at
  end
end
