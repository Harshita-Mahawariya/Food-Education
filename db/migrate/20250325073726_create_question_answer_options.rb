class CreateQuestionAnswerOptions < ActiveRecord::Migration[8.0]
  def change
    create_table :question_answer_options do |t|
      t.references :question_answer, null: false, foreign_key: true
      t.references :question_option, null: false, foreign_key: true
      t.string :question_option_text
      t.text :remarks

      t.timestamps
    end
  end
end
