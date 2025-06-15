class CreateFeedbacks < ActiveRecord::Migration[8.0]
  def change
    create_table :feedbacks do |t|
      t.text :content
      t.integer :overall_satisfaction_rating
      t.integer :student_interest_rating
      t.integer :easy_to_understand_rating
      t.boolean :approved, default: false
      t.boolean :allow_to_show, default: false
      t.references :booking_request, null: false, foreign_key: true

      t.timestamps
    end
  end
end
