class CreateImportFileColumns < ActiveRecord::Migration[8.0]
  def change
    create_table :import_file_columns do |t|
      t.string :display_column_name, limit: 20, null: false, comment: 'display colunm name in csv file '
      t.string :db_column_name, limit: 40, null: false, comment: 'colunm name in database'
      t.string :data_type, limit: 20, null: false, comment: 'datatype = integer, string'
      t.integer :max_length, default: 0, comment: 'max length of string'
      t.integer :display_order, comment: 'Order to display columns'
      t.boolean :allow_empty, default: true, comment: 'Allow empty flag'
      t.boolean :is_reference, default: false, comment: 'True if column is foreign_key'
      t.string :column_model_name, limit: 40, comment: 'if is_reference is true then model name will came. eg Yoyaku, MCategory'
      t.string :reference_column, limit: 40, comment: 'if is_reference is true then model name will came. eg Yoyaku, MCategory'
      t.string :validate_col_value, array: true, default: [], comment: 'This field is used to store value of array eg. tax contains only value [8,10]'
      t.string :file_type, limit: 20, comment: 'which file download or upload using this we have to catch'
      t.string :sample_value, limit: 200, comment: 'sample data save in this column'


      # Indexes
      t.index :display_column_name
      t.index :db_column_name
      t.index :display_order
      t.timestamps
    end
  end
end
