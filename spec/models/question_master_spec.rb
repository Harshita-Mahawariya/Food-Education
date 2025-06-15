# spec/models/question_master_spec.rb
require 'rails_helper'

RSpec.describe QuestionMaster, type: :model do
  it { should belong_to(:question_type) }
  it { should have_many(:question_options) }
  it { should have_many(:question_master_m_classes).dependent(:destroy) }
  it { should have_many(:m_classes).through(:question_master_m_classes) }
end
