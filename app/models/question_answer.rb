# QuestionAnswer model
class QuestionAnswer < ApplicationRecord
  belongs_to :booking_request
  belongs_to :question_type
  belongs_to :question_master
  has_many :question_answer_options, dependent: :destroy
  has_many :question_options, through: :question_answer_options
end
