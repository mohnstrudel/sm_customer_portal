# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_06_17_140000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "citext"
  enable_extension "pg_catalog.plpgsql"

  create_table "admin_users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_admin_users_on_email", unique: true
  end

  create_table "conversations", force: :cascade do |t|
    t.datetime "archived_at"
    t.datetime "created_at", null: false
    t.bigint "customer_id", null: false
    t.string "status", default: "active", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id", "status"], name: "index_conversations_on_customer_id_and_status"
    t.index ["customer_id"], name: "index_conversations_on_customer_id"
    t.index ["customer_id"], name: "index_one_active_conversation_per_customer", unique: true, where: "((status)::text = 'active'::text)"
  end

  create_table "customers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.citext "email", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_customers_on_email", unique: true
  end

  create_table "magic_link_tokens", force: :cascade do |t|
    t.datetime "consumed_at"
    t.datetime "created_at", null: false
    t.bigint "customer_id"
    t.string "email", null: false
    t.datetime "expires_at", null: false
    t.string "order_number", null: false
    t.string "token_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "index_magic_link_tokens_on_customer_id"
    t.index ["token_digest"], name: "index_magic_link_tokens_on_token_digest", unique: true
  end

  create_table "messages", force: :cascade do |t|
    t.text "content", null: false
    t.bigint "conversation_id", null: false
    t.datetime "created_at", null: false
    t.string "role", null: false
    t.datetime "updated_at", null: false
    t.index ["conversation_id"], name: "index_messages_on_conversation_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "customer_id", null: false
    t.datetime "expires_at", null: false
    t.string "ip"
    t.datetime "last_seen_at", null: false
    t.string "token_digest", null: false
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.index ["customer_id"], name: "index_sessions_on_customer_id"
    t.index ["expires_at"], name: "index_sessions_on_expires_at"
    t.index ["token_digest"], name: "index_sessions_on_token_digest", unique: true
  end

  create_table "warehouse_mappings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "storemate_warehouse_id", null: false
    t.string "storemate_warehouse_name"
    t.datetime "synced_at"
    t.datetime "updated_at", null: false
    t.bigint "warehouse_step_id"
    t.index ["storemate_warehouse_id"], name: "index_warehouse_mappings_on_storemate_warehouse_id", unique: true
    t.index ["warehouse_step_id"], name: "index_warehouse_mappings_on_warehouse_step_id"
  end

  create_table "warehouse_steps", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.jsonb "description", default: {}, null: false
    t.jsonb "eta_text", default: {}, null: false
    t.integer "position", default: 0, null: false
    t.jsonb "title", default: {}, null: false
    t.datetime "updated_at", null: false
    t.string "visual", default: "generic", null: false
    t.index ["position"], name: "index_warehouse_steps_on_position"
  end

  add_foreign_key "conversations", "customers"
  add_foreign_key "magic_link_tokens", "customers"
  add_foreign_key "messages", "conversations"
  add_foreign_key "sessions", "customers"
  add_foreign_key "warehouse_mappings", "warehouse_steps"
end
