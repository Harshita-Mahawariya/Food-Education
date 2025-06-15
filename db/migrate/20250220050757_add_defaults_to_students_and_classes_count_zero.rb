class AddDefaultsToStudentsAndClassesCountZero < ActiveRecord::Migration[8.0]
  def change
    change_column_default :temp_school_class_infos, :students_count, 0
    change_column_default :temp_school_class_infos, :classes_count, 0
    change_column_default :school_class_infos, :students_count, 0
    change_column_default :school_class_infos, :classes_count, 0
  end
end
