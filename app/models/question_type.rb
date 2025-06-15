# frozen_string_literal: true

# question_type model
class QuestionType < ApplicationRecord
  enum :questionaire_type, {
    text_box_text: 1,
    text_box_int: 2,
    text_area: 3,
    check_box: 4,
    date_picker: 5,
    drop_down: 6
  }
end
