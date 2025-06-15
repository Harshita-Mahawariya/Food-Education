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

ActiveRecord::Schema[8.0].define(version: 2025_03_26_073446) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "action_text_rich_texts", force: :cascade do |t|
    t.string "name", null: false
    t.text "body"
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["record_type", "record_id", "name"], name: "index_action_text_rich_texts_uniqueness", unique: true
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
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_admins_on_email", unique: true
    t.index ["reset_password_token"], name: "index_admins_on_reset_password_token", unique: true
  end

  create_table "booking_requests", force: :cascade do |t|
    t.string "booking_id"
    t.string "visitor_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "m_class_id", null: false
    t.text "memo"
    t.text "meeting_url"
    t.text "support"
    t.integer "classes_count", default: 0
    t.integer "students_count", default: 0
    t.integer "booking_request_status", default: 1, null: false
    t.string "slug"
    t.index ["m_class_id"], name: "index_booking_requests_on_m_class_id"
    t.index ["slug"], name: "index_booking_requests_on_slug", unique: true
  end

  create_table "done_booking_sequences", force: :cascade do |t|
    t.boolean "start_flag", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "booking_year"
  end

  create_table "feedbacks", force: :cascade do |t|
    t.text "content"
    t.integer "overall_satisfaction_rating"
    t.integer "student_interest_rating"
    t.integer "easy_to_understand_rating"
    t.boolean "approved", default: false
    t.boolean "allow_to_show", default: false
    t.bigint "booking_request_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "opinion"
    t.boolean "allow_admin_to_display", default: false
    t.index ["booking_request_id"], name: "index_feedbacks_on_booking_request_id"
  end

  create_table "friendly_id_slugs", force: :cascade do |t|
    t.string "slug", null: false
    t.integer "sluggable_id", null: false
    t.string "sluggable_type", limit: 50
    t.string "scope"
    t.datetime "created_at"
    t.index ["slug", "sluggable_type", "scope"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type_and_scope", unique: true
    t.index ["slug", "sluggable_type"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type"
    t.index ["sluggable_type", "sluggable_id"], name: "index_friendly_id_slugs_on_sluggable_type_and_sluggable_id"
  end

  create_table "hst_api_logs", force: :cascade do |t|
    t.string "called_api_name", limit: 100
    t.text "request_params"
    t.text "response_params"
    t.string "request_url", limit: 200
    t.string "user_agent"
    t.string "ip_addess", limit: 20
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "visitor_id"
    t.index ["called_api_name"], name: "index_hst_api_logs_on_called_api_name"
    t.index ["request_url"], name: "index_hst_api_logs_on_request_url"
    t.index ["visitor_id"], name: "index_hst_api_logs_on_visitor_id"
  end

  create_table "hst_file_upload_infos", force: :cascade do |t|
    t.string "upload_filename"
    t.string "uploaded_by"
    t.string "module_name"
    t.string "action_name"
    t.text "error_response"
    t.integer "total_records", default: 0
    t.integer "updated_count", default: 0
    t.integer "success_count", default: 0
    t.integer "failure_count", default: 0
    t.boolean "is_success", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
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

  create_table "m_calendars", force: :cascade do |t|
    t.bigint "user_admin_id", null: false
    t.date "set_date"
    t.string "set_month"
    t.boolean "is_am"
    t.boolean "is_pm"
    t.integer "created_by"
    t.integer "updated_by"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_admin_id"], name: "index_m_calendars_on_user_admin_id"
  end

  create_table "m_categories", force: :cascade do |t|
    t.integer "category_code", null: false
    t.string "category_name", null: false
    t.string "subtitle"
    t.text "other_comments"
    t.boolean "status", default: true, null: false
    t.text "other_contents"
    t.integer "created_by"
    t.integer "updated_by"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "slug"
    t.integer "priority", default: 0, null: false
    t.index ["slug"], name: "index_m_categories_on_slug", unique: true
  end

  create_table "m_category_gift_infos", force: :cascade do |t|
    t.bigint "m_category_id", null: false
    t.text "present_contents"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["m_category_id"], name: "index_m_category_gift_infos_on_m_category_id"
  end

  create_table "m_class_attachments", force: :cascade do |t|
    t.bigint "m_class_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["m_class_id"], name: "index_m_class_attachments_on_m_class_id"
  end

  create_table "m_class_settings", force: :cascade do |t|
    t.integer "m_class_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.time "start_time"
    t.time "end_time"
    t.string "meridian_time"
    t.string "panel"
    t.index ["m_class_id"], name: "index_m_class_settings_on_m_class_id"
  end

  create_table "m_class_types", force: :cascade do |t|
    t.string "type_name"
    t.integer "created_by"
    t.integer "updated_by"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "m_classes", force: :cascade do |t|
    t.integer "class_number"
    t.string "class_name"
    t.integer "priority"
    t.bigint "m_category_id", null: false
    t.string "time_required"
    t.text "class_content"
    t.string "detail_information_url"
    t.boolean "status"
    t.bigint "m_class_type_id", null: false
    t.integer "created_by"
    t.integer "updated_by"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "person_in_charge"
    t.string "school_info_display"
    t.string "slug"
    t.boolean "advance_meeting", default: false
    t.string "youtube_url"
    t.index ["m_category_id"], name: "index_m_classes_on_m_category_id"
    t.index ["m_class_type_id"], name: "index_m_classes_on_m_class_type_id"
    t.index ["slug"], name: "index_m_classes_on_slug", unique: true
  end

  create_table "m_users", force: :cascade do |t|
    t.string "name", null: false
    t.integer "created_by"
    t.integer "updated_by"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "question_answer_options", force: :cascade do |t|
    t.bigint "question_answer_id", null: false
    t.bigint "question_option_id", null: false
    t.string "question_option_text"
    t.text "remarks"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["question_answer_id"], name: "index_question_answer_options_on_question_answer_id"
    t.index ["question_option_id"], name: "index_question_answer_options_on_question_option_id"
  end

  create_table "question_answers", force: :cascade do |t|
    t.bigint "booking_request_id", null: false
    t.bigint "question_type_id", null: false
    t.text "answer_text"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "question_master_id", null: false
    t.index ["booking_request_id"], name: "index_question_answers_on_booking_request_id"
    t.index ["question_master_id"], name: "index_question_answers_on_question_master_id"
    t.index ["question_type_id"], name: "index_question_answers_on_question_type_id"
  end

  create_table "question_master_m_classes", force: :cascade do |t|
    t.bigint "question_master_id", null: false
    t.bigint "m_class_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["m_class_id"], name: "index_question_master_m_classes_on_m_class_id"
    t.index ["question_master_id"], name: "index_question_master_m_classes_on_question_master_id"
  end

  create_table "question_masters", force: :cascade do |t|
    t.text "question_text"
    t.bigint "question_type_id", null: false
    t.boolean "status", default: false
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["question_type_id"], name: "index_question_masters_on_question_type_id"
  end

  create_table "question_options", force: :cascade do |t|
    t.bigint "question_master_id", null: false
    t.text "question_option_text"
    t.boolean "need_answer_text", default: false
    t.integer "textbox_type", default: 0
    t.integer "priority"
    t.boolean "status", default: false
    t.integer "integer_min"
    t.integer "integer_max"
    t.integer "string_length"
    t.datetime "deleted_at"
    t.boolean "is_default", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["question_master_id"], name: "index_question_options_on_question_master_id"
  end

  create_table "question_types", force: :cascade do |t|
    t.integer "questionaire_type", default: 1, null: false
    t.integer "priority"
    t.boolean "status", default: false
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "school_class_infos", force: :cascade do |t|
    t.integer "students_count", default: 0
    t.integer "classes_count", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "school_informations_id", null: false
    t.string "booking_id"
    t.index ["school_informations_id"], name: "index_school_class_infos_on_school_informations_id"
  end

  create_table "school_informations", force: :cascade do |t|
    t.string "school_name"
    t.string "school_name_furigana"
    t.string "post_code"
    t.text "address"
    t.string "telephone_number"
    t.string "person_in_charge"
    t.string "person_in_charge_furigana"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "booking_request_id", null: false
    t.index ["booking_request_id"], name: "index_school_informations_on_booking_request_id"
  end

  create_table "shokuiku_common_settings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "key"
    t.string "value"
    t.integer "min_range"
    t.integer "max_range"
    t.string "description"
    t.integer "created_by"
    t.integer "updated_by"
  end

  create_table "shokuiku_otps", force: :cascade do |t|
    t.bigint "otp_code"
    t.string "email_address"
    t.datetime "expiry_time", precision: nil, default: -> { "(CURRENT_TIMESTAMP + 'PT30M'::interval)" }, null: false
    t.boolean "status"
    t.string "visitor_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "slot_bookings", force: :cascade do |t|
    t.bigint "booking_request_id", null: false
    t.datetime "booking_date"
    t.string "slot_time"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "start_time", null: false
    t.datetime "end_time", null: false
    t.boolean "status", default: false
    t.boolean "availability", default: false
    t.integer "number_of_classes", default: 0
    t.string "panel"
    t.string "meridian_time"
    t.integer "students_count", default: 0
    t.string "klass"
    t.string "grade"
    t.integer "priority", default: 1
    t.integer "slot_booking_status", default: 1, null: false
    t.date "preliminary_date"
    t.index ["booking_request_id"], name: "index_slot_bookings_on_booking_request_id"
  end

  create_table "store_informations", force: :cascade do |t|
    t.integer "code"
    t.string "name"
    t.string "city_code"
    t.integer "prefecture_code"
    t.string "prefecture_name"
    t.string "full_address"
    t.string "city_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "booking_request_id", null: false
    t.boolean "conduct_dietary_education_classes", default: false
    t.string "latitude"
    t.string "longitude"
    t.index ["booking_request_id"], name: "index_store_informations_on_booking_request_id"
  end

  create_table "temp_booking_requests", force: :cascade do |t|
    t.string "booking_id"
    t.string "visitor_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "m_class_id", null: false
    t.index ["m_class_id"], name: "index_temp_booking_requests_on_m_class_id"
  end

  create_table "temp_school_class_infos", force: :cascade do |t|
    t.integer "students_count", default: 0
    t.integer "classes_count", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "booking_id"
  end

  create_table "temp_slot_bookings", force: :cascade do |t|
    t.bigint "temp_booking_request_id", null: false
    t.date "booking_date"
    t.string "slot_time"
    t.integer "priority", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "start_time", null: false
    t.datetime "end_time", null: false
    t.boolean "status", default: false
    t.boolean "availability", default: false
    t.integer "number_of_classes", default: 0
    t.string "panel"
    t.string "meridian_time"
    t.index ["temp_booking_request_id"], name: "index_temp_slot_bookings_on_temp_booking_request_id"
  end

  create_table "user_admin_slot_bookings", force: :cascade do |t|
    t.integer "user_admin_id"
    t.bigint "slot_booking_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["slot_booking_id"], name: "index_user_admin_slot_bookings_on_slot_booking_id"
  end

  create_table "visitors", force: :cascade do |t|
    t.string "ip_address", limit: 200
    t.string "referrer", limit: 400
    t.text "user_agent"
    t.string "request_url", limit: 400
    t.boolean "is_mobile", default: false
    t.string "token", limit: 2048
    t.boolean "token_expired", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["token"], name: "index_visitors_on_token"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "booking_requests", "m_classes"
  add_foreign_key "feedbacks", "booking_requests"
  add_foreign_key "m_category_gift_infos", "m_categories"
  add_foreign_key "m_class_attachments", "m_classes"
  add_foreign_key "m_classes", "m_categories"
  add_foreign_key "m_classes", "m_class_types"
  add_foreign_key "question_answer_options", "question_answers"
  add_foreign_key "question_answer_options", "question_options"
  add_foreign_key "question_answers", "booking_requests"
  add_foreign_key "question_answers", "question_masters"
  add_foreign_key "question_answers", "question_types"
  add_foreign_key "question_master_m_classes", "m_classes"
  add_foreign_key "question_master_m_classes", "question_masters"
  add_foreign_key "question_masters", "question_types"
  add_foreign_key "question_options", "question_masters"
  add_foreign_key "school_class_infos", "school_informations", column: "school_informations_id"
  add_foreign_key "school_informations", "booking_requests"
  add_foreign_key "slot_bookings", "booking_requests"
  add_foreign_key "store_informations", "booking_requests"
  add_foreign_key "temp_booking_requests", "m_classes"
  add_foreign_key "temp_slot_bookings", "temp_booking_requests"
  add_foreign_key "user_admin_slot_bookings", "slot_bookings"
end
