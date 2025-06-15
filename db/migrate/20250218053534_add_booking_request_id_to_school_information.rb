class AddBookingRequestIdToSchoolInformation < ActiveRecord::Migration[8.0]
  def change
    add_reference :school_informations, :booking_request, null: false, foreign_key: true
    add_reference :store_informations, :booking_request, null: false, foreign_key: true
  end
end
