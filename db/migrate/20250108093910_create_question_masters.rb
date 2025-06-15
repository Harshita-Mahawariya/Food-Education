class CreateQuestionMasters < ActiveRecord::Migration[8.0]
  def change
    create_table :question_masters do |t|
      t.text :question_text, limit: 2000
      t.references :question_type, null: false, foreign_key: true
      t.boolean :status, default: false
      t.datetime :deleted_at

      t.timestamps
    end
  end
end
