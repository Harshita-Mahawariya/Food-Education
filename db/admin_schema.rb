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

ActiveRecord::Schema[8.0].define(version: 2025_03_04_124050) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "access_controls", force: :cascade do |t|
    t.string "controller_name"
    t.string "main_url"
    t.string "menu_icon"
    t.string "namespace_title"
    t.string "menu_title"
    t.integer "parent_access_control_id"
    t.string "parent_menu_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "menu_color", limit: 50
    t.integer "priority"
    t.integer "module_name"
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.integer "priority", default: 0
    t.boolean "deleted", default: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "admins", force: :cascade do |t|
    t.string "firstname", limit: 60, default: ""
    t.string "lastname", limit: 60, default: ""
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.integer "failed_attempts", default: 0, null: false
    t.string "unlock_token"
    t.datetime "locked_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "otp_secret"
    t.integer "consumed_timestep"
    t.boolean "otp_required_for_login"
    t.boolean "is_tenpo_user", default: false
    t.string "tenpo_code"
    t.string "user_name", limit: 200
    t.string "delivery_day"
    t.boolean "am"
    t.boolean "pm"
    t.boolean "is_tokushimaru_user"
    t.integer "user_type"
    t.integer "car_number"
    t.boolean "reset_session", default: false
    t.integer "user_role", limit: 2
    t.bigint "m_honsha_bumon_id"
    t.integer "bumon_code"
    t.index ["email"], name: "index_admins_on_email", unique: true
    t.index ["m_honsha_bumon_id"], name: "index_admins_on_m_honsha_bumon_id"
    t.index ["reset_password_token"], name: "index_admins_on_reset_password_token", unique: true
    t.index ["unlock_token"], name: "index_admins_on_unlock_token", unique: true
    t.index ["user_name"], name: "index_admins_on_user_name"
  end

  create_table "admins_roles", id: false, force: :cascade do |t|
    t.bigint "admin_id"
    t.bigint "role_id"
    t.index ["admin_id", "role_id"], name: "index_admins_roles_on_admin_id_and_role_id"
    t.index ["admin_id"], name: "index_admins_roles_on_admin_id"
    t.index ["role_id"], name: "index_admins_roles_on_role_id"
  end

  create_table "allergen_mappers", force: :cascade do |t|
    t.bigint "yoyaku_shouhin_id", null: false
    t.bigint "allergen_id", null: false
    t.string "value", default: "0", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["allergen_id"], name: "index_allergen_mappers_on_allergen_id"
    t.index ["yoyaku_shouhin_id"], name: "index_allergen_mappers_on_yoyaku_shouhin_id"
  end

  create_table "allergen_template_mappers", force: :cascade do |t|
    t.integer "template_id"
    t.bigint "allergen_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["allergen_id"], name: "index_allergen_template_mappers_on_allergen_id"
  end

  create_table "allergens", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "code"
    t.string "allergen_image"
  end

  create_table "audits", force: :cascade do |t|
    t.integer "auditable_id"
    t.string "auditable_type"
    t.integer "associated_id"
    t.string "associated_type"
    t.integer "user_id"
    t.string "user_type"
    t.string "username"
    t.string "action"
    t.jsonb "audited_changes"
    t.integer "version", default: 0
    t.string "comment"
    t.string "remote_address"
    t.string "request_uuid"
    t.datetime "created_at"
    t.index ["associated_type", "associated_id"], name: "associated_index"
    t.index ["auditable_type", "auditable_id", "version"], name: "auditable_index"
    t.index ["created_at"], name: "index_audits_on_created_at"
    t.index ["request_uuid"], name: "index_audits_on_request_uuid"
    t.index ["user_id", "user_type"], name: "user_index"
  end

  create_table "bihin_carts", force: :cascade do |t|
    t.bigint "bihin_shouhin_id"
    t.bigint "m_category_id"
    t.bigint "m_tenpo_id", null: false
    t.integer "status", limit: 2, default: 1
    t.bigint "nyuusuu", default: 0
    t.string "image_url", limit: 1000
    t.text "ordering_notes"
    t.integer "order_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "created_by", null: false
    t.bigint "updated_by", null: false
    t.string "additional_info", limit: 1000
    t.index ["bihin_shouhin_id"], name: "index_bihin_carts_on_bihin_shouhin_id"
    t.index ["created_by"], name: "index_bihin_carts_on_created_by"
    t.index ["m_category_id"], name: "index_bihin_carts_on_m_category_id"
    t.index ["m_tenpo_id"], name: "index_bihin_carts_on_m_tenpo_id"
    t.index ["status"], name: "index_bihin_carts_on_status"
    t.index ["updated_by"], name: "index_bihin_carts_on_updated_by"
  end

  create_table "bihin_hatchchu_chumons", force: :cascade do |t|
    t.bigint "bihin_kari_chumon_id", null: false
    t.bigint "nyuusuu", default: 0
    t.integer "status", limit: 2, default: 0
    t.datetime "approved_at"
    t.text "delivery_notes"
    t.boolean "joytech_data_prepared", default: false
    t.datetime "joytech_data_prepared_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "created_by", null: false
    t.bigint "updated_by", null: false
    t.bigint "approved_by"
    t.boolean "is_data_included_in_joytech_file", default: false
    t.string "merged_kari_chumons"
    t.index ["approved_by"], name: "index_bihin_hatchchu_chumons_on_approved_by"
    t.index ["bihin_kari_chumon_id"], name: "index_bihin_hatchchu_chumons_on_bihin_kari_chumon_id"
    t.index ["created_by"], name: "index_bihin_hatchchu_chumons_on_created_by"
    t.index ["updated_by"], name: "index_bihin_hatchchu_chumons_on_updated_by"
  end

  create_table "bihin_joytech_data", force: :cascade do |t|
    t.datetime "create_data_date", null: false
    t.integer "status", limit: 2, default: 0, null: false
    t.bigint "total_product_count", default: 0, null: false
    t.string "created_by", limit: 50
    t.string "updated_by", limit: 50
    t.string "file_url", limit: 200
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.time "start_time"
    t.time "end_time"
    t.string "error_log", limit: 1000
  end

  create_table "bihin_kari_chumons", force: :cascade do |t|
    t.bigint "bihin_shouhin_id", null: false
    t.bigint "m_category_id", null: false
    t.bigint "m_tenpo_id", null: false
    t.bigint "m_honsha_bumon_id"
    t.string "product_name", limit: 200, null: false
    t.bigint "product_system_code", null: false
    t.string "product_name_furigana", limit: 200
    t.string "torihikisaki_name", limit: 50
    t.string "torihikisaki_code", limit: 10
    t.string "product_code", limit: 15, null: false
    t.string "kikaku", limit: 50
    t.string "m_honsha_bumon_code", limit: 3, null: false
    t.string "m_honsha_bumon_name", limit: 100, null: false
    t.string "category_code", null: false
    t.string "category_name", null: false
    t.string "parent_category_code"
    t.string "m_tempo_code", limit: 5, null: false
    t.string "m_tempo_name", limit: 100, null: false
    t.bigint "nyuusuu", default: 0
    t.string "nyuusuu_tanni", limit: 20
    t.integer "status", limit: 2, default: 1
    t.datetime "approved_at"
    t.string "image_url", limit: 1000
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "created_by", null: false
    t.bigint "updated_by", null: false
    t.bigint "approved_by"
    t.integer "bumon_code"
    t.string "merged_kari_chumons"
    t.string "remarks", limit: 1000
    t.string "required_additional_info", limit: 200
    t.string "additional_info", limit: 1000
    t.index ["approved_by"], name: "index_bihin_kari_chumons_on_approved_by"
    t.index ["bihin_shouhin_id"], name: "index_bihin_kari_chumons_on_bihin_shouhin_id"
    t.index ["created_by"], name: "index_bihin_kari_chumons_on_created_by"
    t.index ["m_category_id"], name: "index_bihin_kari_chumons_on_m_category_id"
    t.index ["m_honsha_bumon_id"], name: "index_bihin_kari_chumons_on_m_honsha_bumon_id"
    t.index ["m_tenpo_id"], name: "index_bihin_kari_chumons_on_m_tenpo_id"
    t.index ["product_name"], name: "index_bihin_kari_chumons_on_product_name"
    t.index ["product_name_furigana"], name: "index_bihin_kari_chumons_on_product_name_furigana"
    t.index ["status"], name: "index_bihin_kari_chumons_on_status"
    t.index ["updated_by"], name: "index_bihin_kari_chumons_on_updated_by"
  end

  create_table "bihin_shashin_hatchchu_chumons", force: :cascade do |t|
    t.bigint "bihin_shashin_kari_chumon_id", null: false
    t.bigint "m_honsha_bumon_id"
    t.string "m_honsha_bumon_name", limit: 50
    t.string "delivery_notes", limit: 500
    t.integer "status", limit: 2
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "m_tenpo_id", null: false
    t.bigint "created_by", null: false
    t.bigint "updated_by", null: false
    t.bigint "approved_by"
    t.datetime "approved_at"
    t.index ["approved_by"], name: "index_bihin_shashin_hatchchu_chumons_on_approved_by"
    t.index ["created_by"], name: "index_bihin_shashin_hatchchu_chumons_on_created_by"
    t.index ["m_honsha_bumon_id"], name: "index_bihin_shashin_hatchchu_chumons_on_m_honsha_bumon_id"
    t.index ["m_tenpo_id"], name: "index_bihin_shashin_hatchchu_chumons_on_m_tenpo_id"
    t.index ["updated_by"], name: "index_bihin_shashin_hatchchu_chumons_on_updated_by"
  end

  create_table "bihin_shashin_kari_chumons", force: :cascade do |t|
    t.integer "status", limit: 2, default: 0
    t.bigint "nyuusuu"
    t.string "ordering_notes", limit: 500
    t.datetime "deleted_at"
    t.bigint "m_tenpo_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "created_by", null: false
    t.bigint "updated_by", null: false
    t.bigint "approved_by"
    t.datetime "approved_at"
    t.string "m_tenpo_code", limit: 3
    t.string "m_tenpo_name", limit: 100
    t.integer "bumon_code"
    t.index ["approved_by"], name: "index_bihin_shashin_kari_chumons_on_approved_by"
    t.index ["created_by"], name: "index_bihin_shashin_kari_chumons_on_created_by"
    t.index ["m_tenpo_id"], name: "index_bihin_shashin_kari_chumons_on_m_tenpo_id"
    t.index ["updated_by"], name: "index_bihin_shashin_kari_chumons_on_updated_by"
  end

  create_table "bihin_shouhin_categories", id: false, force: :cascade do |t|
    t.bigint "bihin_shouhin_id", null: false
    t.bigint "m_category_id", null: false
    t.index ["bihin_shouhin_id"], name: "index_bihin_shouhin_categories_on_bihin_shouhin_id"
    t.index ["m_category_id"], name: "index_bihin_shouhin_categories_on_m_category_id"
  end

  create_table "bihin_shouhins", force: :cascade do |t|
    t.bigint "product_system_code", null: false
    t.string "product_code", limit: 15, null: false
    t.string "product_name", limit: 200, null: false
    t.string "product_name_furigana", limit: 200
    t.string "torihikisaki_name", limit: 50
    t.string "kikaku", limit: 50
    t.bigint "nyuusuu", default: 0
    t.string "nyuusuu_tanni", limit: 20
    t.string "torihikisaki_code", limit: 10
    t.bigint "m_honsha_bumon_id", null: false
    t.integer "status", limit: 2, default: 1
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "created_by", null: false
    t.bigint "updated_by", null: false
    t.string "class_code", limit: 10, default: "0", null: false
    t.boolean "is_tekihasso_shouhin", default: false
    t.string "required_additional_info", limit: 200
    t.integer "product_type", limit: 2, default: 1
    t.index ["created_by"], name: "index_bihin_shouhins_on_created_by"
    t.index ["m_honsha_bumon_id"], name: "index_bihin_shouhins_on_m_honsha_bumon_id"
    t.index ["product_code"], name: "index_bihin_shouhins_on_product_code"
    t.index ["product_name"], name: "index_bihin_shouhins_on_product_name"
    t.index ["product_name_furigana"], name: "index_bihin_shouhins_on_product_name_furigana"
    t.index ["product_system_code"], name: "index_bihin_shouhins_on_product_system_code", unique: true
    t.index ["status"], name: "index_bihin_shouhins_on_status"
    t.index ["torihikisaki_code"], name: "index_bihin_shouhins_on_torihikisaki_code"
    t.index ["updated_by"], name: "index_bihin_shouhins_on_updated_by"
  end

  create_table "bihin_subscription_hatchchu_chumons", force: :cascade do |t|
    t.bigint "bihin_shouhin_id", null: false
    t.bigint "m_tenpo_id", null: false
    t.bigint "m_honsha_bumon_id"
    t.string "product_name", limit: 200, null: false
    t.bigint "product_system_code", null: false
    t.string "product_name_furigana", limit: 200
    t.string "torihikisaki_name", limit: 50
    t.string "torihikisaki_code", limit: 10
    t.string "product_code", limit: 15, null: false
    t.string "kikaku", limit: 50
    t.string "m_honsha_bumon_code", limit: 3, null: false
    t.string "m_honsha_bumon_name", limit: 100, null: false
    t.string "m_tempo_code", limit: 5, null: false
    t.string "m_tempo_name", limit: 100, null: false
    t.bigint "nyuusuu", default: 0
    t.string "nyuusuu_tanni", limit: 20
    t.integer "status", limit: 2, default: 1
    t.datetime "approved_at"
    t.datetime "joytech_data_prepared_date"
    t.string "delivery_notes", limit: 1000
    t.boolean "joytech_data_prepared", default: false, null: false
    t.string "image_url", limit: 1000
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "created_by", null: false
    t.bigint "updated_by", null: false
    t.bigint "approved_by"
    t.boolean "is_data_included_in_joytech_file", default: false
    t.index ["approved_by"], name: "index_bihin_subscription_hatchchu_chumons_on_approved_by"
    t.index ["bihin_shouhin_id"], name: "index_bihin_subscription_hatchchu_chumons_on_bihin_shouhin_id"
    t.index ["created_by"], name: "index_bihin_subscription_hatchchu_chumons_on_created_by"
    t.index ["m_honsha_bumon_id"], name: "index_bihin_subscription_hatchchu_chumons_on_m_honsha_bumon_id"
    t.index ["m_tenpo_id"], name: "index_bihin_subscription_hatchchu_chumons_on_m_tenpo_id"
    t.index ["product_name"], name: "index_bihin_subscription_hatchchu_chumons_on_product_name"
    t.index ["status"], name: "index_bihin_subscription_hatchchu_chumons_on_status"
    t.index ["updated_by"], name: "index_bihin_subscription_hatchchu_chumons_on_updated_by"
  end

  create_table "bihin_subscription_setting_datewises", force: :cascade do |t|
    t.bigint "admin_id", null: false
    t.bigint "bihin_subscription_setting_id", null: false
    t.bigint "modified_nyuusuu", default: 0, null: false
    t.date "modified_date", null: false
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "updated_by", null: false
    t.index ["admin_id"], name: "index_bihin_subscription_setting_datewises_on_admin_id"
    t.index ["updated_by"], name: "index_bihin_subscription_setting_datewises_on_updated_by"
  end

  create_table "bihin_subscription_settings", force: :cascade do |t|
    t.bigint "admin_id", null: false
    t.bigint "bihin_shouhin_id", null: false
    t.bigint "m_tenpo_id", null: false
    t.date "start_date", null: false
    t.bigint "nyuusuu", default: 0
    t.bigint "week_day", null: false
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "updated_by", null: false
    t.index ["admin_id"], name: "index_bihin_subscription_settings_on_admin_id"
    t.index ["bihin_shouhin_id"], name: "index_bihin_subscription_settings_on_bihin_shouhin_id"
    t.index ["m_tenpo_id"], name: "index_bihin_subscription_settings_on_m_tenpo_id"
    t.index ["updated_by"], name: "index_bihin_subscription_settings_on_updated_by"
  end

  create_table "bk_yoyaku_zaikos", force: :cascade do |t|
    t.bigint "item_code", null: false
    t.integer "total_zaiko", default: 0, null: false
    t.integer "purchased_zaiko"
    t.integer "remaining_zaiko", null: false
    t.string "action", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "center"
    t.date "delivery_date"
  end

  create_table "cart_items", force: :cascade do |t|
    t.string "shouhin_name", limit: 1000, null: false
    t.bigint "item_code", null: false
    t.integer "quantity", limit: 2, null: false
    t.integer "category_code", null: false
    t.string "category_name", limit: 100, null: false
    t.bigint "price_with_tax", default: 0, null: false
    t.bigint "price_without_tax", default: 0, null: false
    t.bigint "subtotal_with_tax", default: 0, null: false
    t.bigint "subtotal_without_tax", default: 0, null: false
    t.integer "discount_in_per", limit: 2, default: 0, null: false
    t.integer "tax_in_per", limit: 2, default: 0, null: false
    t.float "tax_on_sub_total", default: 0.0, null: false
    t.bigint "sub_total_with_tax_with_discount", default: 0, null: false
    t.boolean "out_of_stock", default: false, null: false
    t.boolean "limited_quantity", default: false, null: false
    t.string "image_url", null: false
    t.bigint "cart_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "price_with_discount_without_tax", default: 0
    t.integer "price_with_discount_with_tax", default: 0
    t.date "delivery_date"
    t.index ["cart_id"], name: "index_cart_items_on_cart_id"
    t.index ["category_code"], name: "index_cart_items_on_category_code"
    t.index ["category_name"], name: "index_cart_items_on_category_name"
    t.index ["item_code"], name: "index_cart_items_on_item_code"
    t.index ["shouhin_name"], name: "index_cart_items_on_shouhin_name"
  end

  create_table "carts", force: :cascade do |t|
    t.integer "visitor_id"
    t.integer "customer_id"
    t.integer "yoyaku_id", null: false
    t.integer "order_id"
    t.bigint "product_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "is_reviewed", default: false
    t.boolean "restrict", default: false
    t.integer "user_type"
    t.index ["customer_id"], name: "index_carts_on_customer_id"
    t.index ["order_id"], name: "index_carts_on_order_id"
    t.index ["visitor_id"], name: "index_carts_on_visitor_id"
    t.index ["yoyaku_id"], name: "index_carts_on_yoyaku_id"
  end

  create_table "cities", force: :cascade do |t|
    t.integer "code", limit: 2, null: false
    t.string "name", limit: 50, null: false
    t.bigint "prefecture_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_cities_on_code"
    t.index ["name"], name: "index_cities_on_name"
    t.index ["prefecture_id"], name: "index_cities_on_prefecture_id"
  end

  create_table "common_settings", force: :cascade do |t|
    t.text "value", null: false
    t.datetime "start_time", null: false
    t.datetime "end_time", null: false
    t.text "key", null: false
    t.string "description", limit: 500, null: false
    t.integer "updated_by", null: false
    t.integer "created_by", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_common_settings_on_key"
  end

  create_table "customers", force: :cascade do |t|
    t.string "email", limit: 30, null: false
    t.string "token", limit: 2048
    t.bigint "sign_in_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "belc_cust", default: false
    t.text "belc_token"
    t.string "belc_point_card_no", limit: 13
  end

  create_table "done_obento_order_number_seqs", force: :cascade do |t|
    t.date "order_number_seq_date", null: false
    t.boolean "start_flag", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["order_number_seq_date"], name: "index_done_obento_order_number_seqs_on_order_number_seq_date", unique: true
  end

  create_table "done_order_number_seqs", force: :cascade do |t|
    t.date "order_number_seq_date", null: false
    t.boolean "start_flag", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["order_number_seq_date"], name: "index_done_order_number_seqs_on_order_number_seq_date", unique: true
  end

  create_table "email_templates", force: :cascade do |t|
    t.string "name"
    t.string "slug"
    t.string "subject"
    t.text "body_text"
    t.text "body_html"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "go_yoyaku_allergens", force: :cascade do |t|
    t.bigint "go_yoyaku_shouhin_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "allergen_template_mapper_id"
    t.index ["allergen_template_mapper_id"], name: "index_go_yoyaku_allergens_on_allergen_template_mapper_id"
    t.index ["go_yoyaku_shouhin_id"], name: "index_go_yoyaku_allergens_on_go_yoyaku_shouhin_id"
  end

  create_table "go_yoyaku_cart_items", force: :cascade do |t|
    t.bigint "go_yoyaku_cart_id", null: false
    t.string "shouhin_name", limit: 200, null: false
    t.string "shouhin_code", limit: 10, null: false
    t.integer "shouhin_number", null: false
    t.integer "quantity", default: 0, null: false
    t.bigint "price_with_tax", default: 0, null: false
    t.bigint "price_without_tax", default: 0, null: false
    t.bigint "subtotal_with_tax", default: 0, null: false
    t.bigint "subtotal_without_tax", default: 0, null: false
    t.integer "tax", limit: 2, null: false
    t.string "category_code_one", limit: 10, null: false
    t.string "category_code_name", limit: 200, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "image_url"
    t.float "tax_on_subtotal"
    t.string "kikaku"
    t.text "biko"
    t.index ["category_code_one"], name: "index_go_yoyaku_cart_items_on_category_code_one"
    t.index ["go_yoyaku_cart_id"], name: "index_go_yoyaku_cart_items_on_go_yoyaku_cart_id"
    t.index ["price_with_tax"], name: "index_go_yoyaku_cart_items_on_price_with_tax"
    t.index ["price_without_tax"], name: "index_go_yoyaku_cart_items_on_price_without_tax"
    t.index ["shouhin_code"], name: "index_go_yoyaku_cart_items_on_shouhin_code"
    t.index ["shouhin_name"], name: "index_go_yoyaku_cart_items_on_shouhin_name"
  end

  create_table "go_yoyaku_carts", force: :cascade do |t|
    t.bigint "product_count", default: 0, null: false
    t.bigint "total_amount_with_tax", default: 0, null: false
    t.boolean "is_pricing_sticker_needed", default: false, null: false
    t.boolean "is_chopsticks_needed", default: false, null: false
    t.boolean "display_selling_price", default: false, null: false
    t.integer "chopsticks_quantity", default: 0, null: false
    t.bigint "admin_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.date "delivery_date"
    t.string "delivery_time"
    t.text "biko"
    t.text "admin_notes"
    t.bigint "m_tenpo_id"
    t.index ["admin_id"], name: "index_go_yoyaku_carts_on_admin_id"
    t.index ["m_tenpo_id"], name: "index_go_yoyaku_carts_on_m_tenpo_id"
  end

  create_table "go_yoyaku_customers", force: :cascade do |t|
    t.string "customer_mei", limit: 500, null: false
    t.string "customer_sei", limit: 500, null: false
    t.string "customer_mei_furigana", limit: 500, null: false
    t.string "customer_sei_furigana", limit: 500, null: false
    t.integer "customer_contact_type", limit: 2, null: false
    t.string "customer_mobile_number", limit: 300
    t.string "customer_telephone_number", limit: 300
    t.string "customer_email_address", limit: 300
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "go_yoyaku_carts_id"
    t.string "validation_through"
    t.index ["customer_contact_type"], name: "index_go_yoyaku_customers_on_customer_contact_type"
    t.index ["customer_email_address"], name: "index_go_yoyaku_customers_on_customer_email_address"
    t.index ["customer_mei"], name: "index_go_yoyaku_customers_on_customer_mei"
    t.index ["customer_mobile_number"], name: "index_go_yoyaku_customers_on_customer_mobile_number"
    t.index ["customer_sei"], name: "index_go_yoyaku_customers_on_customer_sei"
    t.index ["customer_telephone_number"], name: "index_go_yoyaku_customers_on_customer_telephone_number"
    t.index ["go_yoyaku_carts_id"], name: "index_go_yoyaku_customers_on_go_yoyaku_carts_id"
  end

  create_table "go_yoyaku_emails", force: :cascade do |t|
    t.bigint "go_yoyaku_order_id", null: false
    t.integer "type", limit: 2, null: false
    t.bigint "order_notification_category"
    t.integer "lambda_status", default: 0, null: false, comment: "0 - before lambda call, 1 - send success, 2 - failure"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["go_yoyaku_order_id"], name: "index_go_yoyaku_emails_on_go_yoyaku_order_id"
  end

  create_table "go_yoyaku_order_bumons", force: :cascade do |t|
    t.bigint "go_chumon_bumons_id", null: false
    t.string "gochumon_bumon_code", limit: 5, null: false
    t.string "gochumon_bumon_name", limit: 1000, null: false
    t.string "tantosha_mei", limit: 500
    t.bigint "go_yoyaku_orders_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "go_yoyaku_carts_id"
    t.index ["go_chumon_bumons_id"], name: "index_go_yoyaku_order_bumons_on_go_chumon_bumons_id"
    t.index ["go_yoyaku_carts_id"], name: "index_go_yoyaku_order_bumons_on_go_yoyaku_carts_id"
    t.index ["go_yoyaku_orders_id"], name: "index_go_yoyaku_order_bumons_on_go_yoyaku_orders_id"
    t.index ["gochumon_bumon_code"], name: "index_go_yoyaku_order_bumons_on_gochumon_bumon_code"
    t.index ["gochumon_bumon_name"], name: "index_go_yoyaku_order_bumons_on_gochumon_bumon_name"
  end

  create_table "go_yoyaku_order_items", force: :cascade do |t|
    t.bigint "go_yoyaku_order_id", null: false
    t.string "shouhin_name", limit: 200, null: false
    t.string "shouhin_code", null: false
    t.integer "shouhin_number", null: false
    t.integer "quantity", null: false
    t.integer "price_with_tax", default: 0, null: false
    t.integer "price_without_tax", default: 0, null: false
    t.integer "subtotal_with_tax", default: 0, null: false
    t.integer "subtotal_without_tax", default: 0, null: false
    t.integer "tax", null: false
    t.float "tax_on_subtotal", default: 0.0, null: false
    t.string "category_code_one", null: false
    t.string "category_name", limit: 200, null: false
    t.text "biko"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "image_url"
    t.string "kikaku"
    t.index ["go_yoyaku_order_id"], name: "index_go_yoyaku_order_items_on_go_yoyaku_order_id"
  end

  create_table "go_yoyaku_order_otps", force: :cascade do |t|
    t.bigint "otp_code", null: false
    t.string "email_address"
    t.string "phone_number"
    t.datetime "expiry_time", precision: nil, default: -> { "(CURRENT_TIMESTAMP + 'PT30M'::interval)" }, null: false
    t.boolean "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "lambda_status", default: 0, null: false, comment: "0 - before lambda call, 1 - send success, 2 - failure"
    t.bigint "cart_id", null: false
    t.index ["cart_id"], name: "index_go_yoyaku_order_otps_on_cart_id"
  end

  create_table "go_yoyaku_order_status_histories", force: :cascade do |t|
    t.integer "status", default: 0, null: false
    t.bigint "go_yoyaku_order_id", null: false
    t.bigint "admin_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["admin_id"], name: "index_go_yoyaku_order_status_histories_on_admin_id"
    t.index ["go_yoyaku_order_id"], name: "index_go_yoyaku_order_status_histories_on_go_yoyaku_order_id"
    t.index ["status"], name: "index_go_yoyaku_order_status_histories_on_status"
  end

  create_table "go_yoyaku_orders", force: :cascade do |t|
    t.string "order_number", limit: 15, null: false
    t.integer "order_status", null: false
    t.integer "product_count", default: 0
    t.text "biko"
    t.text "admin_notes"
    t.datetime "cancelled_at", precision: nil
    t.integer "m_tenpos_id", null: false
    t.integer "total_amount_with_tax", default: 0, null: false
    t.date "delivery_date"
    t.string "delivery_time"
    t.boolean "is_pricing_sticker_needed", default: false, null: false
    t.boolean "is_chopsticks_needed", default: false, null: false
    t.boolean "display_selling_price", default: false, null: false
    t.integer "chopsticks_quantity", default: 0, null: false
    t.bigint "admin_id", null: false
    t.bigint "go_chumon_customer_id", null: false
    t.string "qr_code_url", limit: 1000
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "is_total_amount_checked", default: false
    t.boolean "is_total_quantity_checked", default: false
    t.string "customer_mei_furigana"
    t.string "customer_sei_furigana"
    t.string "store_name"
    t.index ["admin_id"], name: "index_go_yoyaku_orders_on_admin_id"
    t.index ["customer_mei_furigana"], name: "index_go_yoyaku_orders_on_customer_mei_furigana"
    t.index ["customer_sei_furigana"], name: "index_go_yoyaku_orders_on_customer_sei_furigana"
    t.index ["go_chumon_customer_id"], name: "index_go_yoyaku_orders_on_go_chumon_customer_id"
    t.index ["order_number"], name: "index_go_yoyaku_orders_on_order_number", unique: true
    t.index ["store_name"], name: "index_go_yoyaku_orders_on_store_name"
  end

  create_table "go_yoyaku_question_answers", force: :cascade do |t|
    t.bigint "question_module_mapper_id", null: false
    t.bigint "go_yoyaku_order_item_id"
    t.bigint "go_yoyaku_cart_item_id"
    t.bigint "question_type_id", null: false
    t.integer "question_option_id"
    t.text "answer_text"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "question_option_text"
    t.boolean "is_check_box_checked", default: false
    t.string "radio_select"
    t.string "dropdown_select"
    t.index ["go_yoyaku_cart_item_id"], name: "index_go_yoyaku_question_answers_on_go_yoyaku_cart_item_id"
    t.index ["go_yoyaku_order_item_id"], name: "index_go_yoyaku_question_answers_on_go_yoyaku_order_item_id"
    t.index ["question_module_mapper_id"], name: "index_go_yoyaku_question_answers_on_question_module_mapper_id"
    t.index ["question_option_id"], name: "index_go_yoyaku_question_answers_on_question_option_id"
    t.index ["question_type_id"], name: "index_go_yoyaku_question_answers_on_question_type_id"
  end

  create_table "go_yoyaku_shouhins", force: :cascade do |t|
    t.string "shouhin_code", limit: 10, null: false
    t.integer "shouhin_number", default: 0, null: false
    t.string "shouhin_name", limit: 200, null: false
    t.string "kikaku", limit: 200, null: false
    t.integer "price_without_tax", null: false
    t.integer "price_with_tax", null: false
    t.integer "tax", default: 10, null: false
    t.date "deadline_date"
    t.time "delivery_start_time"
    t.time "delivery_end_time"
    t.string "yobi1", limit: 1000
    t.string "yobi2", limit: 1000
    t.integer "category_code_one", null: false
    t.integer "bumon_code", null: false
    t.text "description"
    t.text "shouhin_comment"
    t.text "other_display_info"
    t.integer "recommanded_order", default: 0
    t.integer "created_by", null: false
    t.integer "updated_by"
    t.boolean "is_active", default: true, null: false
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "shouhin_name_hiragana", limit: 200
    t.string "top_page_product_group", limit: 200
    t.boolean "display_front_img", default: false
    t.string "front_img_alignment", limit: 10
    t.string "s3_img_path", limit: 1000
    t.string "top_page_note1", limit: 200
    t.string "top_page_note2", limit: 200
    t.string "top_page_note3", limit: 200
    t.string "top_page_note4", limit: 200
    t.string "top_page_note5", limit: 200
    t.string "top_page_note6", limit: 200
    t.string "top_page_note7", limit: 200
    t.string "top_page_note8", limit: 200
    t.string "pieces", limit: 20
    t.index ["bumon_code"], name: "index_go_yoyaku_shouhins_on_bumon_code"
    t.index ["category_code_one"], name: "index_go_yoyaku_shouhins_on_category_code_one"
    t.index ["created_at"], name: "index_go_yoyaku_shouhins_on_created_at"
    t.index ["is_active"], name: "index_go_yoyaku_shouhins_on_is_active"
    t.index ["recommanded_order"], name: "index_go_yoyaku_shouhins_on_recommanded_order"
    t.index ["shouhin_code"], name: "index_go_yoyaku_shouhins_on_shouhin_code"
    t.index ["shouhin_name"], name: "index_go_yoyaku_shouhins_on_shouhin_name"
    t.index ["shouhin_number"], name: "index_go_yoyaku_shouhins_on_shouhin_number"
    t.index ["updated_at"], name: "index_go_yoyaku_shouhins_on_updated_at"
  end

  create_table "go_yoyaku_sqs_queue_infos", force: :cascade do |t|
    t.string "order_number", limit: 15, null: false
    t.boolean "create_email_sent", default: false
    t.boolean "order_cancelled", default: false
    t.datetime "create_email_sent_at"
    t.datetime "order_canceled_at"
    t.boolean "order_cancel_email_sent", default: false
    t.datetime "order_cancel_email_sent_at"
    t.datetime "order_cancelled_at"
    t.boolean "edit_order_email_sent", default: false
    t.datetime "edit_order_email_sent_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "hst_api_logs", force: :cascade do |t|
    t.string "called_api_name", limit: 100
    t.string "order_no", limit: 30
    t.text "request_params"
    t.text "response_params"
    t.string "request_url", limit: 200
    t.string "user_agent"
    t.string "ip_addess", limit: 20
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "visitor_id"
    t.index ["called_api_name"], name: "index_hst_api_logs_on_called_api_name"
    t.index ["order_no"], name: "index_hst_api_logs_on_order_no"
    t.index ["request_url"], name: "index_hst_api_logs_on_request_url"
    t.index ["visitor_id"], name: "index_hst_api_logs_on_visitor_id"
  end

  create_table "hst_file_upload_infos", force: :cascade do |t|
    t.string "uploaded_filename", null: false
    t.string "uploaded_by", null: false
    t.string "module_name", null: false
    t.string "action_name", null: false
    t.text "error_response"
    t.integer "total_records"
    t.integer "updated_count"
    t.integer "success_count"
    t.integer "failure_count"
    t.integer "is_success"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "other_infos"
  end

  create_table "hst_obento_zaikos", force: :cascade do |t|
    t.integer "sunday_zaiko", default: 0
    t.integer "monday_zaiko", default: 0
    t.integer "tuesday_zaiko", default: 0
    t.integer "wednesday_zaiko", default: 0
    t.integer "thursday_zaiko", default: 0
    t.integer "friday_zaiko", default: 0
    t.integer "saturday_zaiko", default: 0
    t.integer "updated_by"
    t.bigint "obento_zaiko_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "item_code", limit: 30
    t.index ["obento_zaiko_id"], name: "index_hst_obento_zaikos_on_obento_zaiko_id"
  end

  create_table "hst_yoyaku_zaikos", force: :cascade do |t|
    t.bigint "item_code", null: false
    t.integer "zaiko", null: false
    t.string "operation", null: false
    t.integer "updated_by", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "status", limit: 2
    t.integer "center"
    t.date "delivery_date"
  end

  create_table "import_file_columns", force: :cascade do |t|
    t.string "display_column_name", limit: 20, null: false, comment: "display colunm name in csv file "
    t.string "db_column_name", limit: 40, null: false, comment: "colunm name in database"
    t.string "data_type", limit: 20, null: false, comment: "datatype = integer, string"
    t.integer "max_length", default: 0, comment: "max length of string"
    t.integer "display_order", comment: "Order to display columns"
    t.boolean "allow_empty", default: true, comment: "Allow empty flag"
    t.boolean "is_reference", default: false, comment: "True if column is foreign_key"
    t.string "column_model_name", limit: 40, comment: "if is_reference is true then model name will came. eg Yoyaku, MCategory"
    t.string "reference_column", limit: 40, comment: "if is_reference is true then model name will came. eg Yoyaku, MCategory"
    t.string "validate_col_value", default: [], comment: "This field is used to store value of array eg. tax contains only value [8,10]", array: true
    t.string "file_type", limit: 20, comment: "which file download or upload using this we have to catch"
    t.string "sample_value", limit: 200, comment: "sample data save in this column"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["db_column_name"], name: "index_import_file_columns_on_db_column_name"
    t.index ["display_column_name"], name: "index_import_file_columns_on_display_column_name"
    t.index ["display_order"], name: "index_import_file_columns_on_display_order"
  end

  create_table "login_activities", force: :cascade do |t|
    t.string "scope"
    t.string "strategy"
    t.string "identity"
    t.boolean "success"
    t.string "failure_reason"
    t.string "admin_type"
    t.bigint "admin_id"
    t.string "context"
    t.string "ip"
    t.text "user_agent"
    t.text "referrer"
    t.datetime "created_at"
    t.index ["admin_type", "admin_id"], name: "index_login_activities_on_admin"
    t.index ["identity"], name: "index_login_activities_on_identity"
    t.index ["ip"], name: "index_login_activities_on_ip"
  end

  create_table "m_bumons", force: :cascade do |t|
    t.integer "code"
    t.string "name", limit: 50
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_m_bumons_on_code"
    t.index ["name"], name: "index_m_bumons_on_name"
  end

  create_table "m_categories", force: :cascade do |t|
    t.string "category_name", null: false
    t.integer "priority", default: 0
    t.boolean "status", default: false, null: false
    t.integer "created_by", null: false
    t.integer "updated_by"
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "category_code", null: false
    t.integer "parent_category_code"
    t.integer "module_name"
    t.string "tag_line", limit: 500
  end

  create_table "m_honsha_bumons", force: :cascade do |t|
    t.string "code", limit: 3, null: false
    t.string "name", limit: 100, null: false
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "created_by", null: false
    t.bigint "updated_by", null: false
    t.boolean "is_joytech", default: false, null: false
    t.index ["code"], name: "index_m_honsha_bumons_on_code", unique: true
    t.index ["created_by"], name: "index_m_honsha_bumons_on_created_by"
    t.index ["name"], name: "index_m_honsha_bumons_on_name", unique: true
    t.index ["updated_by"], name: "index_m_honsha_bumons_on_updated_by"
  end

  create_table "m_tenpos", force: :cascade do |t|
    t.string "code", limit: 5, null: false
    t.string "name", null: false
    t.string "store_katakana", limit: 100, null: false
    t.integer "prefecture_code", limit: 2, null: false
    t.integer "city_code", limit: 2, null: false
    t.string "prefecture_name", limit: 100, null: false
    t.string "full_address", limit: 200, null: false
    t.string "city_name", limit: 100, null: false
    t.string "address1", limit: 200, null: false
    t.string "address2", limit: 200, null: false
    t.string "phone_no", limit: 12, null: false
    t.string "business_hours", limit: 100, null: false
    t.boolean "status", default: false, null: false
    t.integer "created_by", null: false
    t.string "updated_by"
    t.integer "deleted_by"
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "tokushimaru", default: false
    t.datetime "maintanance_start_date"
    t.datetime "maintanance_end_date"
    t.boolean "obento_supply", default: false
    t.integer "center"
    t.string "maintanance_dates", default: [], comment: "This field is used to set maintanace dates of store", array: true
    t.string "order_deadline"
    t.string "delivery_time"
    t.integer "tenpo_type"
    t.string "tenpo_master_name", limit: 100
    t.string "tenpo_email", limit: 100
    t.string "hanbai_sekininsha", limit: 100
    t.index ["city_code"], name: "index_m_tenpos_on_city_code"
    t.index ["code"], name: "index_m_tenpos_on_code"
    t.index ["hanbai_sekininsha"], name: "index_m_tenpos_on_hanbai_sekininsha"
    t.index ["name"], name: "index_m_tenpos_on_name"
    t.index ["prefecture_name"], name: "index_m_tenpos_on_prefecture_name"
    t.index ["status"], name: "index_m_tenpos_on_status"
    t.index ["tenpo_master_name"], name: "index_m_tenpos_on_tenpo_master_name"
  end

  create_table "manual_downloads", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "mst_file_imports", force: :cascade do |t|
    t.string "yoyaku_name", limit: 20, null: false
    t.string "yoyaku_file_name", limit: 30, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["yoyaku_file_name"], name: "index_mst_file_imports_on_yoyaku_file_name"
    t.index ["yoyaku_name"], name: "index_mst_file_imports_on_yoyaku_name"
  end

  create_table "oauth_access_tokens", force: :cascade do |t|
    t.bigint "resource_owner_id"
    t.bigint "application_id", null: false
    t.string "token", null: false
    t.string "refresh_token"
    t.integer "expires_in"
    t.datetime "revoked_at", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.string "scopes"
    t.string "previous_refresh_token", default: "", null: false
    t.index ["application_id"], name: "index_oauth_access_tokens_on_application_id"
    t.index ["refresh_token"], name: "index_oauth_access_tokens_on_refresh_token", unique: true
    t.index ["resource_owner_id"], name: "index_oauth_access_tokens_on_resource_owner_id"
    t.index ["token"], name: "index_oauth_access_tokens_on_token", unique: true
  end

  create_table "oauth_applications", force: :cascade do |t|
    t.string "name", null: false
    t.string "uid", null: false
    t.string "secret", null: false
    t.text "redirect_uri"
    t.string "scopes", default: "", null: false
    t.boolean "confidential", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["uid"], name: "index_oauth_applications_on_uid", unique: true
  end

  create_table "obento_cart_items", force: :cascade do |t|
    t.bigint "obento_cart_id", null: false
    t.string "shouhin_name", limit: 1000
    t.string "maker_name", limit: 1000
    t.string "item_code", limit: 30
    t.integer "quantity"
    t.integer "price_without_tax"
    t.integer "price_with_tax"
    t.integer "subtotal_without_tax"
    t.integer "subtotal_with_tax"
    t.integer "tax"
    t.float "tax_on_subtotal"
    t.boolean "out_of_stock"
    t.string "image_url", limit: 1000
    t.string "jan_code", limit: 13
    t.bigint "shouhin_number"
    t.string "kikaku", limit: 500
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "category_code_one", null: false
    t.index ["obento_cart_id"], name: "index_obento_cart_items_on_obento_cart_id"
  end

  create_table "obento_carts", force: :cascade do |t|
    t.bigint "obento_user_id", null: false
    t.integer "product_count"
    t.string "user_department", limit: 500
    t.string "user_name", limit: 500
    t.string "user_surname", limit: 500
    t.string "user_name_furigana", limit: 500
    t.string "user_surname_furigana", limit: 500
    t.string "user_telephone_number", limit: 15
    t.string "user_email_address", limit: 300
    t.string "user_address", limit: 500
    t.string "delivery_notes", limit: 500
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "user_mobile_number", limit: 15
    t.boolean "is_reviewed", default: false
    t.integer "obento_order_id"
    t.date "delivery_date", null: false
    t.integer "created_by", default: 1
    t.index ["obento_user_id"], name: "index_obento_carts_on_obento_user_id"
  end

  create_table "obento_companies", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.text "address", null: false
    t.boolean "status", default: false, null: false
    t.string "phone_no", limit: 12, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "postal_code"
    t.string "city"
    t.string "bcc_mail", limit: 70
    t.string "customer_code"
    t.string "invoice_email"
    t.string "person_in_charge"
    t.string "department_name"
  end

  create_table "obento_company_tenpos", force: :cascade do |t|
    t.bigint "obento_company_id", null: false
    t.bigint "m_tenpo_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["m_tenpo_id"], name: "index_obento_company_tenpos_on_m_tenpo_id"
    t.index ["obento_company_id"], name: "index_obento_company_tenpos_on_obento_company_id"
  end

  create_table "obento_holiday_masters", force: :cascade do |t|
    t.string "holiday_name", limit: 500, null: false
    t.datetime "holiday_date", null: false
    t.bigint "m_tenpos_id"
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["m_tenpos_id"], name: "index_obento_holiday_masters_on_m_tenpos_id"
  end

  create_table "obento_inquiries", force: :cascade do |t|
    t.text "company_name"
    t.text "inquiry_person_name"
    t.text "inquiry_person_name_furigana"
    t.string "department_name"
    t.string "number_of_lunch_boxes"
    t.string "inquiry_person_email"
    t.text "company_address"
    t.string "company_phone_number"
    t.bigint "m_tenpo_id", null: false
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "remarks"
    t.boolean "send_followup_email", default: false
    t.integer "inquiry_status", default: 1
    t.string "company_postal_code", limit: 500
    t.string "company_city", limit: 500
    t.string "invoice_email"
    t.string "customer_code"
    t.string "person_in_charge"
    t.index ["company_name"], name: "index_obento_inquiries_on_company_name"
    t.index ["m_tenpo_id"], name: "index_obento_inquiries_on_m_tenpo_id"
    t.index ["number_of_lunch_boxes"], name: "index_obento_inquiries_on_number_of_lunch_boxes"
  end

  create_table "obento_invox_report_downloads", force: :cascade do |t|
    t.string "year_month"
    t.boolean "print_receipt", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "obento_month_titles", force: :cascade do |t|
    t.string "year_month", limit: 6, null: false
    t.string "title", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "m_tenpos_id"
    t.index ["m_tenpos_id"], name: "index_obento_month_titles_on_m_tenpos_id"
  end

  create_table "obento_notification_tokens", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "device_token"
    t.string "device_info"
    t.bigint "obento_companies_id"
    t.bigint "obento_users_id"
    t.bigint "m_tenpos_id"
    t.datetime "deleted_at"
    t.index ["m_tenpos_id"], name: "index_obento_notification_tokens_on_m_tenpos_id"
    t.index ["obento_companies_id"], name: "index_obento_notification_tokens_on_obento_companies_id"
    t.index ["obento_users_id"], name: "index_obento_notification_tokens_on_obento_users_id"
  end

  create_table "obento_notifications", force: :cascade do |t|
    t.text "notification_body"
    t.datetime "start_datetime"
    t.datetime "end_datetime"
    t.boolean "status", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at"
    t.bigint "m_tenpo_id"
    t.index ["m_tenpo_id"], name: "index_obento_notifications_on_m_tenpo_id"
  end

  create_table "obento_order_items", force: :cascade do |t|
    t.bigint "obento_order_id", null: false
    t.string "shouhin_name", limit: 1000
    t.string "maker_name", limit: 1000
    t.string "item_code", limit: 30
    t.integer "quantity"
    t.integer "category_code_one"
    t.integer "price_without_tax"
    t.integer "price_with_tax"
    t.integer "subtotal_without_tax"
    t.integer "subtotal_with_tax"
    t.integer "tax"
    t.float "tax_on_subtotal"
    t.boolean "out_of_stock"
    t.string "png_image_url", limit: 1000
    t.string "image_url", limit: 1000
    t.string "jan_code", limit: 13
    t.bigint "shouhin_number"
    t.string "kikaku", limit: 500
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "shouhin_code"
    t.index ["obento_order_id"], name: "index_obento_order_items_on_obento_order_id"
  end

  create_table "obento_order_row_mutex_locks", force: :cascade do |t|
    t.datetime "update_time"
  end

  create_table "obento_order_status_histories", force: :cascade do |t|
    t.integer "status"
    t.bigint "obento_order_id", null: false
    t.bigint "obento_user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "admin_id"
    t.index ["obento_order_id"], name: "index_obento_order_status_histories_on_obento_order_id"
    t.index ["obento_user_id"], name: "index_obento_order_status_histories_on_obento_user_id"
  end

  create_table "obento_orders", force: :cascade do |t|
    t.bigint "obento_user_id", null: false
    t.integer "product_count"
    t.string "user_department", limit: 500
    t.string "user_name", limit: 500
    t.string "user_name_furigana", limit: 500
    t.string "user_surname_furigana", limit: 500
    t.string "user_telephone_number", limit: 15
    t.string "user_mobile_number", limit: 15
    t.string "user_email_address", limit: 300
    t.string "user_address", limit: 500
    t.string "delivery_notes", limit: 5000
    t.date "delivery_date", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "order_status", default: 1
    t.string "order_number", limit: 15, null: false
    t.datetime "cancelled_at"
    t.text "admin_notes"
    t.bigint "m_tenpos_id"
    t.bigint "total_with_tax"
    t.string "user_surname", limit: 500, null: false
    t.boolean "order_complete_mail_sent", default: false
    t.boolean "order_edit_mail_sent", default: false
    t.boolean "order_cancel_mail_sent", default: false
    t.datetime "order_complete_mail_sent_at"
    t.datetime "order_edit_mail_sent_at"
    t.datetime "order_cancel_mail_sent_at"
    t.index ["m_tenpos_id"], name: "index_obento_orders_on_m_tenpos_id"
    t.index ["obento_user_id"], name: "index_obento_orders_on_obento_user_id"
  end

  create_table "obento_otps", force: :cascade do |t|
    t.string "otp", limit: 4, null: false
    t.string "email", null: false
    t.datetime "expired_at", null: false
    t.boolean "email_sent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "obento_shouhins", force: :cascade do |t|
    t.bigint "shouhin_year_month", null: false
    t.integer "shouhin_code", null: false
    t.datetime "sales_start_date"
    t.datetime "sale_end_date"
    t.string "jan_code", limit: 13, null: false
    t.string "item_code", limit: 30, null: false
    t.bigint "shouhin_number", null: false
    t.string "maker_name", limit: 255
    t.string "shouhin_name", limit: 1000, null: false
    t.string "kikaku", limit: 500
    t.bigint "price_without_tax", default: 0
    t.integer "price_with_tax", default: 0, null: false
    t.integer "tax", default: 0, null: false
    t.integer "category_code_one", null: false
    t.integer "category_code_two"
    t.integer "department_code", null: false
    t.text "description"
    t.text "shouhin_comment"
    t.integer "created_by", null: false
    t.integer "updated_by"
    t.datetime "deleted_at"
    t.boolean "status"
    t.boolean "display_on_top_page", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "m_tenpos_id"
    t.bigint "top_page_order", default: 0
    t.bigint "top_page_on_header", default: 0
    t.boolean "display_on_header", default: false
    t.text "calorie"
    t.boolean "is_new_shouhin", default: false
    t.index ["deleted_at"], name: "index_obento_shouhins_on_deleted_at"
    t.index ["m_tenpos_id"], name: "index_obento_shouhins_on_m_tenpos_id"
    t.index ["maker_name"], name: "index_obento_shouhins_on_maker_name"
    t.index ["shouhin_code"], name: "index_obento_shouhins_on_shouhin_code"
    t.index ["shouhin_name"], name: "index_obento_shouhins_on_shouhin_name"
    t.index ["shouhin_number"], name: "index_obento_shouhins_on_shouhin_number"
    t.index ["shouhin_year_month"], name: "index_obento_shouhins_on_shouhin_year_month"
    t.index ["status"], name: "index_obento_shouhins_on_status"
  end

  create_table "obento_users", force: :cascade do |t|
    t.string "firstname", default: ""
    t.string "lastname", default: ""
    t.string "firstname_kana", default: ""
    t.string "lastname_kana", default: ""
    t.string "mobile_no", null: false
    t.string "department_name", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.integer "failed_attempts", default: 0, null: false
    t.string "unlock_token"
    t.datetime "locked_at"
    t.boolean "is_admin", default: true
    t.bigint "obento_company_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "is_password_reset", default: false
    t.bigint "user_created_by_id"
    t.bigint "user_updated_by_id"
    t.datetime "deleted_at"
    t.index ["email"], name: "index_obento_users_on_email", unique: true
    t.index ["obento_company_id"], name: "index_obento_users_on_obento_company_id"
    t.index ["reset_password_token"], name: "index_obento_users_on_reset_password_token", unique: true
    t.index ["unlock_token"], name: "index_obento_users_on_unlock_token", unique: true
    t.index ["user_created_by_id"], name: "index_obento_users_on_user_created_by_id"
    t.index ["user_updated_by_id"], name: "index_obento_users_on_user_updated_by_id"
  end

  create_table "obento_zaikos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "item_code", limit: 30
    t.integer "sunday_zaiko", default: 0
    t.integer "monday_zaiko", default: 0
    t.integer "tuesday_zaiko", default: 0
    t.integer "wednesday_zaiko", default: 0
    t.integer "thursday_zaiko", default: 0
    t.integer "friday_zaiko", default: 0
    t.integer "saturday_zaiko", default: 0
  end

  create_table "order_items", force: :cascade do |t|
    t.string "shouhin_name", limit: 1000, null: false
    t.string "image_url", null: false
    t.bigint "item_code", null: false
    t.integer "quantity", limit: 2, null: false
    t.string "category_code", null: false
    t.string "category_name", limit: 100, null: false
    t.integer "discount_in_per", limit: 2, null: false
    t.bigint "price_with_tax", default: 0, null: false
    t.bigint "price_without_tax", default: 0, null: false
    t.integer "tax_in_per", limit: 2, default: 0, null: false
    t.bigint "subtotal_with_tax", default: 0, null: false
    t.bigint "subtotal_without_tax", default: 0, null: false
    t.float "tax_on_subtotal", default: 0.0, null: false
    t.bigint "subtotal_with_tax_with_discount", default: 0, null: false
    t.bigint "order_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "limited_quantity", default: false, null: false
    t.boolean "deleted", default: false, null: false
    t.integer "price_with_discount_without_tax", default: 0
    t.integer "price_with_discount_with_tax", default: 0
    t.integer "shouhin_code", default: 0, null: false
    t.string "maker_name"
    t.integer "department_code", default: 0, null: false
    t.integer "shouhin_number", default: 0, null: false
    t.date "delivery_date"
    t.index ["category_code"], name: "index_order_items_on_category_code"
    t.index ["category_name"], name: "index_order_items_on_category_name"
    t.index ["department_code"], name: "index_order_items_on_department_code"
    t.index ["item_code"], name: "index_order_items_on_item_code"
    t.index ["maker_name"], name: "index_order_items_on_maker_name"
    t.index ["order_id"], name: "index_order_items_on_order_id"
    t.index ["shouhin_code"], name: "index_order_items_on_shouhin_code"
    t.index ["shouhin_name"], name: "index_order_items_on_shouhin_name"
    t.index ["shouhin_number"], name: "index_order_items_on_shouhin_number"
  end

  create_table "order_row_mutex_locks", force: :cascade do |t|
    t.datetime "update_time"
  end

  create_table "order_status_histories", force: :cascade do |t|
    t.integer "status", default: 1
    t.bigint "order_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "admin_id"
    t.index ["order_id"], name: "index_order_status_histories_on_order_id"
  end

  create_table "original_yoyaku_zaikos", force: :cascade do |t|
    t.bigint "item_code", null: false
    t.integer "zaiko", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "center"
    t.date "delivery_date"
  end

  create_table "otps", force: :cascade do |t|
    t.string "otp", limit: 4, null: false
    t.bigint "visitor_id", null: false
    t.datetime "expired_at", null: false
    t.boolean "email_sent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "yoyaku_id"
    t.string "email", limit: 30, null: false
    t.boolean "expired", default: false
    t.string "shokuiku_visitor_id"
    t.string "booking_id"
    t.index ["visitor_id"], name: "index_otps_on_visitor_id"
    t.index ["yoyaku_id"], name: "index_otps_on_yoyaku_id"
  end

  create_table "prefectures", force: :cascade do |t|
    t.integer "code", limit: 2, null: false
    t.string "name", limit: 50, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "logo_url"
    t.index ["code"], name: "index_prefectures_on_code"
    t.index ["name"], name: "index_prefectures_on_name"
  end

  create_table "question_masters", force: :cascade do |t|
    t.string "question_text", limit: 500
    t.bigint "question_type_id", null: false
    t.boolean "status", default: false
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["question_type_id"], name: "index_question_masters_on_question_type_id"
  end

  create_table "question_module_mappers", force: :cascade do |t|
    t.integer "module_name"
    t.string "shouhin_type", null: false
    t.bigint "shouhin_id", null: false
    t.bigint "question_master_id", null: false
    t.integer "priority", default: 0
    t.boolean "status", default: false
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["question_master_id"], name: "index_question_module_mappers_on_question_master_id"
    t.index ["shouhin_type", "shouhin_id"], name: "index_question_module_mappers_on_shouhin"
  end

  create_table "question_options", force: :cascade do |t|
    t.bigint "question_master_id", null: false
    t.text "question_option_text"
    t.boolean "need_answer_text", default: false
    t.integer "textbox_type", default: 0
    t.integer "priority", default: 0
    t.boolean "status", default: false
    t.datetime "deleted_at"
    t.boolean "is_default"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["question_master_id"], name: "index_question_options_on_question_master_id"
  end

  create_table "question_types", force: :cascade do |t|
    t.integer "questionaire_type"
    t.integer "priority", default: 0
    t.boolean "status", default: false
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "reception_department_masters", force: :cascade do |t|
    t.string "bumon_code", limit: 5, null: false
    t.string "bumon_name", limit: 1000, null: false
    t.boolean "is_required", default: false, null: false
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["bumon_code"], name: "index_reception_department_masters_on_bumon_code"
    t.index ["bumon_name"], name: "index_reception_department_masters_on_bumon_name"
    t.index ["is_required"], name: "index_reception_department_masters_on_is_required"
  end

  create_table "roles", force: :cascade do |t|
    t.string "name"
    t.string "resource_type"
    t.bigint "resource_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name", "resource_type", "resource_id"], name: "index_roles_on_name_and_resource_type_and_resource_id"
    t.index ["resource_type", "resource_id"], name: "index_roles_on_resource"
  end

  create_table "roles_access_controls", force: :cascade do |t|
    t.integer "access_control_id"
    t.integer "role_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["access_control_id"], name: "index_roles_access_controls_on_access_control_id"
    t.index ["role_id"], name: "index_roles_access_controls_on_role_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.string "session_id", null: false
    t.text "data"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["session_id"], name: "index_sessions_on_session_id", unique: true
    t.index ["updated_at"], name: "index_sessions_on_updated_at"
  end

  create_table "sqs_queue_infos", force: :cascade do |t|
    t.string "order_number", limit: 15, null: false
    t.boolean "email_sent", default: false
    t.boolean "inventory_deducted", default: false
    t.boolean "order_canceled", default: false
    t.datetime "email_sent_at"
    t.datetime "inventory_deducted_at"
    t.datetime "order_canceled_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "order_cancel_email_sent_at"
    t.boolean "order_edit_email_sent", default: false
    t.datetime "order_edit_email_sent_at"
    t.boolean "order_edit_inventory_deducted", default: false
    t.datetime "order_edit_inventory_deducted_at"
    t.boolean "is_tenpo_order", default: false
    t.boolean "reminder_sent", default: false
    t.datetime "reminder_sent_at"
    t.index ["order_number"], name: "index_sqs_queue_infos_on_order_number"
  end

  create_table "store_notifications", force: :cascade do |t|
    t.text "notification_body"
    t.boolean "status"
    t.datetime "start_datetime"
    t.datetime "end_datetime"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "module_name"
  end

  create_table "visitors", force: :cascade do |t|
    t.string "ip_address", limit: 20
    t.string "referrer", limit: 400
    t.text "user_agent"
    t.string "request_url", limit: 400
    t.boolean "is_mobile", default: false
    t.string "token", limit: 2048
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "token_expired", default: false
    t.index ["token"], name: "index_visitors_on_token"
  end

  create_table "yoyaku_file_columns", force: :cascade do |t|
    t.string "display_column_name", limit: 20, null: false, comment: "display colunm name in csv file "
    t.string "db_column_name", limit: 40, null: false, comment: "colunm name in database"
    t.string "data_type", limit: 20, null: false, comment: "datatype = integer, string"
    t.integer "max_length", default: 0, comment: "max length of string"
    t.integer "display_order", comment: "Order to display columns"
    t.boolean "allow_empty", default: true, comment: "Allow empty flag"
    t.boolean "is_reference", default: false, comment: "True if column is foreign_key"
    t.string "column_model_name", limit: 40, comment: "if is_reference is true then model name will came. eg Yoyaku, MCategory"
    t.string "reference_column", limit: 40, comment: "if is_reference is true then model name will came. eg Yoyaku, MCategory"
    t.string "validate_col_value", default: [], comment: "This field is used to store value of array eg. tax contains only value [8,10]", array: true
    t.bigint "mst_file_import_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "sample_value", limit: 200
    t.index ["db_column_name"], name: "index_yoyaku_file_columns_on_db_column_name"
    t.index ["display_column_name"], name: "index_yoyaku_file_columns_on_display_column_name"
    t.index ["display_order"], name: "index_yoyaku_file_columns_on_display_order"
    t.index ["mst_file_import_id"], name: "index_yoyaku_file_columns_on_mst_file_import_id"
  end

  create_table "yoyaku_inventory_movements", force: :cascade do |t|
    t.string "order_id"
    t.bigint "item_code"
    t.integer "quantity"
    t.string "operation"
    t.string "operation_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "status", default: 1, comment: "zaiko_opration => status: 1: in_progress, 2: completed"
    t.date "delivery_date"
    t.integer "center"
  end

  create_table "yoyaku_shouhin_exclude_tenpo_mappers", force: :cascade do |t|
    t.integer "yoyaku_shouhins_id"
    t.integer "m_tenpos_id"
    t.integer "yoyaku_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "yoyaku_shouhins", force: :cascade do |t|
    t.string "shouhin_year_month", limit: 6, null: false
    t.string "shouhin_code", limit: 7, null: false
    t.integer "short_number"
    t.string "jan_code"
    t.bigint "item_code", null: false
    t.string "maker_name", limit: 255
    t.string "shouhin_name", limit: 1000, null: false
    t.string "kikaku", limit: 255, null: false
    t.integer "price_without_tax", null: false
    t.integer "price_with_tax", null: false
    t.integer "price_with_discount_without_tax", default: 0
    t.integer "price_with_discount_with_tax", default: 0
    t.integer "tax", default: 10, null: false
    t.date "deadline_date"
    t.string "pre_order_one", limit: 255
    t.string "pre_order_two", limit: 255
    t.integer "category_code_one", null: false
    t.integer "category_code_two"
    t.bigint "yoyaku_id"
    t.integer "department_code", null: false
    t.string "order_specification", limit: 255
    t.integer "strawberry_count", limit: 2
    t.text "shouhin_comment"
    t.boolean "limited_quantity"
    t.integer "candle_message", limit: 2, default: 0
    t.integer "number_of_candle", limit: 2
    t.integer "bonus_point", limit: 2
    t.string "label", limit: 255
    t.string "delivery_date", limit: 350
    t.integer "rust_removal", limit: 2, default: 0
    t.text "other_display_info"
    t.integer "screw_cap", limit: 2
    t.integer "created_by", null: false
    t.integer "updated_by"
    t.boolean "status"
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "shouhin_number", default: 0, null: false
    t.text "description"
    t.integer "with_strawberries", limit: 2
    t.boolean "legal_confrim_flag"
    t.boolean "delivery_time", default: false
    t.text "privilege"
    t.boolean "tokuten_flag", default: false
    t.integer "order_count", default: 0
    t.time "delivery_start_time"
    t.time "delivery_end_time"
    t.integer "zaiko_type", default: 3
    t.string "vendor_name", limit: 100
    t.integer "direct_to_store"
    t.boolean "is_merge_product", default: false
    t.string "merged_product_code_list"
    t.boolean "tojitsuurinyurokyu"
    t.boolean "products_for_new_employees", default: false
    t.string "mobile_images", default: [], array: true
    t.string "desktop_images", default: [], array: true
    t.string "desktop_l_images", default: [], array: true
    t.string "tokuten_variant_image"
    t.index ["deleted_at"], name: "index_yoyaku_shouhins_on_deleted_at"
    t.index ["maker_name"], name: "index_yoyaku_shouhins_on_maker_name"
    t.index ["shouhin_code"], name: "index_yoyaku_shouhins_on_shouhin_code"
    t.index ["shouhin_name"], name: "index_yoyaku_shouhins_on_shouhin_name"
    t.index ["status"], name: "index_yoyaku_shouhins_on_status"
    t.index ["vendor_name"], name: "index_yoyaku_shouhins_on_vendor_name"
    t.index ["yoyaku_id"], name: "index_yoyaku_shouhins_on_yoyaku_id"
  end

  create_table "yoyaku_taishou_shouhins", force: :cascade do |t|
    t.bigint "yoyaku_id", null: false
    t.bigint "yoyaku_shouhin_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["yoyaku_id"], name: "index_yoyaku_taishou_shouhins_on_yoyaku_id"
    t.index ["yoyaku_shouhin_id"], name: "index_yoyaku_taishou_shouhins_on_yoyaku_shouhin_id"
  end

  create_table "yoyaku_zaikos", force: :cascade do |t|
    t.bigint "item_code", null: false
    t.integer "total_zaiko", default: 0, null: false
    t.integer "purchased_zaiko"
    t.integer "remaining_zaiko", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "center"
    t.date "delivery_date"
  end

  create_table "yoyakus", force: :cascade do |t|
    t.string "name", limit: 255, null: false
    t.string "slug", limit: 100, null: false
    t.datetime "yoyaku_start_datetime", null: false
    t.datetime "yoyaku_end_datetime", null: false
    t.string "yoyaku_notes", limit: 3000
    t.datetime "delivery_period_start_date", null: false
    t.datetime "delivery_period_end_date", null: false
    t.string "delivery_note", limit: 3000
    t.integer "created_by"
    t.integer "updated_by"
    t.boolean "status", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "mst_file_import_id", null: false
    t.datetime "deleted_at"
    t.boolean "tokushimaru", default: false
    t.string "manual_file_title", limit: 100
    t.string "tokushimaru_manual_file_title", limit: 100
    t.integer "manual_uploaded_by"
    t.datetime "manual_uploaded_at"
    t.integer "tokushimaru_manual_uploaded_by"
    t.datetime "tokushimaru_manual_uploaded_at"
    t.index ["deleted_at"], name: "index_yoyakus_on_deleted_at"
    t.index ["mst_file_import_id"], name: "index_yoyakus_on_mst_file_import_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "admins", "m_honsha_bumons"
  add_foreign_key "allergen_mappers", "allergens"
  add_foreign_key "allergen_template_mappers", "allergens"
  add_foreign_key "bihin_carts", "admins", column: "created_by"
  add_foreign_key "bihin_carts", "admins", column: "updated_by"
  add_foreign_key "bihin_carts", "bihin_shouhins"
  add_foreign_key "bihin_carts", "m_categories"
  add_foreign_key "bihin_carts", "m_tenpos"
  add_foreign_key "bihin_hatchchu_chumons", "admins", column: "approved_by"
  add_foreign_key "bihin_hatchchu_chumons", "admins", column: "created_by"
  add_foreign_key "bihin_hatchchu_chumons", "admins", column: "updated_by"
  add_foreign_key "bihin_hatchchu_chumons", "bihin_kari_chumons"
  add_foreign_key "bihin_kari_chumons", "admins", column: "approved_by"
  add_foreign_key "bihin_kari_chumons", "admins", column: "created_by"
  add_foreign_key "bihin_kari_chumons", "admins", column: "updated_by"
  add_foreign_key "bihin_kari_chumons", "bihin_shouhins"
  add_foreign_key "bihin_kari_chumons", "m_categories"
  add_foreign_key "bihin_kari_chumons", "m_honsha_bumons"
  add_foreign_key "bihin_kari_chumons", "m_tenpos"
  add_foreign_key "bihin_shashin_hatchchu_chumons", "admins", column: "approved_by"
  add_foreign_key "bihin_shashin_hatchchu_chumons", "admins", column: "created_by"
  add_foreign_key "bihin_shashin_hatchchu_chumons", "admins", column: "updated_by"
  add_foreign_key "bihin_shashin_hatchchu_chumons", "m_honsha_bumons"
  add_foreign_key "bihin_shashin_hatchchu_chumons", "m_tenpos"
  add_foreign_key "bihin_shashin_kari_chumons", "admins", column: "approved_by"
  add_foreign_key "bihin_shashin_kari_chumons", "admins", column: "created_by"
  add_foreign_key "bihin_shashin_kari_chumons", "admins", column: "updated_by"
  add_foreign_key "bihin_shashin_kari_chumons", "m_tenpos"
  add_foreign_key "bihin_shouhin_categories", "bihin_shouhins"
  add_foreign_key "bihin_shouhin_categories", "m_categories"
  add_foreign_key "bihin_shouhins", "admins", column: "created_by"
  add_foreign_key "bihin_shouhins", "admins", column: "updated_by"
  add_foreign_key "bihin_subscription_hatchchu_chumons", "admins", column: "approved_by"
  add_foreign_key "bihin_subscription_hatchchu_chumons", "admins", column: "created_by"
  add_foreign_key "bihin_subscription_hatchchu_chumons", "admins", column: "updated_by"
  add_foreign_key "bihin_subscription_hatchchu_chumons", "bihin_shouhins"
  add_foreign_key "bihin_subscription_hatchchu_chumons", "m_honsha_bumons"
  add_foreign_key "bihin_subscription_hatchchu_chumons", "m_tenpos"
  add_foreign_key "bihin_subscription_setting_datewises", "admins"
  add_foreign_key "bihin_subscription_setting_datewises", "admins", column: "updated_by"
  add_foreign_key "bihin_subscription_setting_datewises", "bihin_subscription_settings"
  add_foreign_key "bihin_subscription_settings", "admins"
  add_foreign_key "bihin_subscription_settings", "admins", column: "updated_by"
  add_foreign_key "bihin_subscription_settings", "bihin_shouhins"
  add_foreign_key "bihin_subscription_settings", "m_tenpos"
  add_foreign_key "cart_items", "carts"
  add_foreign_key "go_yoyaku_allergens", "allergen_template_mappers"
  add_foreign_key "go_yoyaku_allergens", "go_yoyaku_shouhins"
  add_foreign_key "go_yoyaku_cart_items", "go_yoyaku_carts"
  add_foreign_key "go_yoyaku_carts", "admins"
  add_foreign_key "go_yoyaku_carts", "m_tenpos"
  add_foreign_key "go_yoyaku_order_bumons", "go_yoyaku_orders", column: "go_yoyaku_orders_id"
  add_foreign_key "go_yoyaku_order_bumons", "reception_department_masters", column: "go_chumon_bumons_id"
  add_foreign_key "go_yoyaku_order_items", "go_yoyaku_orders"
  add_foreign_key "go_yoyaku_order_status_histories", "admins"
  add_foreign_key "go_yoyaku_order_status_histories", "go_yoyaku_orders"
  add_foreign_key "go_yoyaku_orders", "admins"
  add_foreign_key "go_yoyaku_question_answers", "go_yoyaku_cart_items"
  add_foreign_key "go_yoyaku_question_answers", "go_yoyaku_order_items"
  add_foreign_key "go_yoyaku_question_answers", "question_module_mappers"
  add_foreign_key "go_yoyaku_question_answers", "question_options"
  add_foreign_key "go_yoyaku_question_answers", "question_types"
  add_foreign_key "hst_obento_zaikos", "obento_zaikos"
  add_foreign_key "m_honsha_bumons", "admins", column: "created_by"
  add_foreign_key "m_honsha_bumons", "admins", column: "updated_by"
  add_foreign_key "oauth_access_tokens", "oauth_applications", column: "application_id"
  add_foreign_key "obento_cart_items", "obento_carts"
  add_foreign_key "obento_carts", "obento_users"
  add_foreign_key "obento_company_tenpos", "m_tenpos"
  add_foreign_key "obento_company_tenpos", "obento_companies"
  add_foreign_key "obento_inquiries", "m_tenpos"
  add_foreign_key "obento_month_titles", "m_tenpos", column: "m_tenpos_id"
  add_foreign_key "obento_notification_tokens", "m_tenpos", column: "m_tenpos_id"
  add_foreign_key "obento_notification_tokens", "obento_companies", column: "obento_companies_id"
  add_foreign_key "obento_notification_tokens", "obento_users", column: "obento_users_id"
  add_foreign_key "obento_notifications", "m_tenpos"
  add_foreign_key "obento_order_items", "obento_orders"
  add_foreign_key "obento_order_status_histories", "obento_orders"
  add_foreign_key "obento_order_status_histories", "obento_users"
  add_foreign_key "obento_orders", "m_tenpos", column: "m_tenpos_id"
  add_foreign_key "obento_orders", "obento_users"
  add_foreign_key "obento_shouhins", "m_tenpos", column: "m_tenpos_id"
  add_foreign_key "obento_users", "admins", column: "user_created_by_id"
  add_foreign_key "obento_users", "admins", column: "user_updated_by_id"
  add_foreign_key "obento_users", "obento_companies"
  add_foreign_key "question_masters", "question_types"
  add_foreign_key "question_module_mappers", "question_masters"
  add_foreign_key "question_options", "question_masters"
  add_foreign_key "yoyaku_file_columns", "mst_file_imports"
  add_foreign_key "yoyaku_shouhins", "yoyakus"
  add_foreign_key "yoyaku_taishou_shouhins", "yoyakus"
  add_foreign_key "yoyakus", "mst_file_imports"
end
