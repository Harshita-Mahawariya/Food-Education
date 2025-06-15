# spec/models/question_type_spec.rb
require 'rails_helper'

RSpec.describe QuestionType, type: :model do
  describe "enums" do
    it "defines the correct enums for questionaire_type" do
      expect(QuestionType.questionaire_types).to include(
        "text_box_integer" => 1,
        "text_box_text" => 2,
        "radio" => 3,
        "check_box" => 4,
        "dropdown" => 5
      )
    end
  end
end
