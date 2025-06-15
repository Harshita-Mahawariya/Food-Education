class AddQuestionMasterToQuestionAnswer < ActiveRecord::Migration[8.0]
  def change
    add_reference :question_answers, :question_master, null: false, foreign_key: true
  end
end
