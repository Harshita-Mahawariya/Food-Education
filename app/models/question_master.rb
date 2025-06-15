# frozen_string_literal: true

# QuestionMaster model
class QuestionMaster < ApplicationRecord
  belongs_to :question_type
  has_many :question_options
  has_many :question_answers

  has_many :question_master_m_classes, dependent: :destroy
  has_many :m_classes, through: :question_master_m_classes
end
