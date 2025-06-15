class CreateQuestionMasterMClasses < ActiveRecord::Migration[8.0]
  def change
    create_table :question_master_m_classes do |t|
      t.references :question_master, null: false, foreign_key: true
      t.references :m_class, null: false, foreign_key: true

      t.timestamps
    end
  end
end
