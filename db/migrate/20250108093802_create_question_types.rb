class CreateQuestionTypes < ActiveRecord::Migration[8.0]
  def change
    create_table :question_types do |t|
      t.integer :questionaire_type, default: 1, null: false
      t.integer :priority
      t.boolean :status, default: false
      t.datetime :deleted_at

      t.timestamps
    end
  end
end
