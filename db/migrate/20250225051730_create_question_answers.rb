class CreateQuestionAnswers < ActiveRecord::Migration[8.0]
  def change
    create_table :question_answers do |t|
      t.references :booking_request, null: false, foreign_key: true
      t.references :question_type, null: false, foreign_key: true
      t.references :question_option, null: false, foreign_key: true
      t.references :question_master_m_class, null: false, foreign_key: true
      t.text :answer_text
      t.text :question_option_text
      t.boolean :is_checkbox_checked, default: false
      t.string :radio_select
      t.string :dropdown_select

      t.timestamps
    end
  end
end
