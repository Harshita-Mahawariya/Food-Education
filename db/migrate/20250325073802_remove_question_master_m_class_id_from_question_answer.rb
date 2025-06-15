class RemoveQuestionMasterMClassIdFromQuestionAnswer < ActiveRecord::Migration[8.0]
  def change
    remove_reference :question_answers, :question_master_m_class, null: false, foreign_key: true
    remove_column :question_answers, :is_checkbox_checked
    remove_column :question_answers, :radio_select
    remove_column :question_answers, :dropdown_select
    remove_column :question_answers, :question_option_text
    remove_reference :question_answers, :question_option, null: false, foreign_key: true
  end
end
