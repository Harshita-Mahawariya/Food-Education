class CreateSchoolClassInfos < ActiveRecord::Migration[8.0]
  def change
    create_table :school_class_infos do |t|
      t.integer :students_count
      t.integer :classes_count

      t.timestamps
    end
  end
end
