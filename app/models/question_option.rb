# frozen_string_literal: true

# QuestionOption model
class QuestionOption < ApplicationRecord
  belongs_to :question_master

  enum :textbox_type, { blank: 0, numberonly: 1, textbox: 2, date_picker: 3, text_area: 4 }
end
