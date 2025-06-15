class CreateQuestionOptions < ActiveRecord::Migration[8.0]
  def change
    create_table :question_options do |t|
      t.references :question_master, null: false, foreign_key: true
      t.text :question_option_text, limit: 2000
      t.boolean :need_answer_text, default: false
      t.integer :textbox_type, default: 0
      t.integer :priority
      t.boolean :status, default: false
      t.integer :integer_min
      t.integer :integer_max
      t.integer :string_length
      t.datetime :deleted_at
      t.boolean :is_default, default: false

      t.timestamps
    end
  end
end
