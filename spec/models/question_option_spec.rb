# spec/models/question_option_spec.rb
require 'rails_helper'

RSpec.describe QuestionOption, type: :model do
  it { should belong_to(:question_master) }
end
