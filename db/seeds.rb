admin = UserAdmin.first
# Create MClassTypes
puts 'Seeding MClassTypes...'

class_types = [
  '出前型',
  'オンライン型',
  '動画',
  '出前型・オンライン型'
]

class_types.each do |type_name|
  MClassType.find_or_create_by(type_name: type_name) do |type|
    type.created_by = admin.id
    type.updated_by = admin.id
  end
end

6.times do |i|
  QuestionType.find_or_create_by(questionaire_type: i + 1, status: true, priority: i + 1)
end

ImportFileColumn.create!(display_column_name: 'メール', db_column_name: 'user_admin_id', data_type: 'string', max_length: 200, display_order: 1, allow_empty: false, is_reference: true, column_model_name: 'UserAdmin', reference_column: 'email', validate_col_value: [], file_type: 'ShokuikuCalendar',
                         sample_value: '1')

ImportFileColumn.create!(display_column_name: '日付(YYYY/MM/DD)', db_column_name: 'set_date', data_type: 'string', max_length: 200, display_order: 2, allow_empty: false, is_reference: false, column_model_name: nil, reference_column: nil, validate_col_value: [], file_type: 'ShokuikuCalendar',
                         sample_value: '2025/05/13')

ImportFileColumn.create!(display_column_name: 'AM', db_column_name: 'is_am', data_type: 'boolean', max_length: nil, display_order: 3, allow_empty: false, is_reference: false, column_model_name: nil, reference_column: nil, validate_col_value: [], file_type: 'ShokuikuCalendar', sample_value: '〇')

ImportFileColumn.create!(display_column_name: 'PM', db_column_name: 'is_pm', data_type: 'boolean', max_length: nil, display_order: 4, allow_empty: false, is_reference: false, column_model_name: nil, reference_column: nil, validate_col_value: [], file_type: 'ShokuikuCalendar', sample_value: '✕')
