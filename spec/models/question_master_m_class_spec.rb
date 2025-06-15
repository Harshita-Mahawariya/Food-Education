# spec/models/question_master_m_class_spec.rb
require 'rails_helper'

RSpec.describe QuestionMasterMClass, type: :model do
  it { should belong_to(:question_master) }
  it { should belong_to(:m_class) }
end
