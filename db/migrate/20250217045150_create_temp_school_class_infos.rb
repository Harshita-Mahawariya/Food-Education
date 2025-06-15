class CreateTempSchoolClassInfos < ActiveRecord::Migration[8.0]
  def change
    create_table :temp_school_class_infos do |t|
      t.integer :students_count
      t.integer :classes_count

      t.timestamps
    end
  end
end
