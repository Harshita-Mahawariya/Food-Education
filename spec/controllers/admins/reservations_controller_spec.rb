require 'rails_helper'

RSpec.describe Admins::ReservationsController, type: :controller do
  before do
    allow(controller).to receive(:authenticate_user_admin!).and_return(true)
    allow(controller).to receive(:current_user_admin).and_return(UserAdmin.new(email: 'test@example.com'))
  end
  let(:m_category) { FactoryBot.create(:m_category) }
  let(:m_class_type) { FactoryBot.create(:m_class_type) }
  let(:m_class) { FactoryBot.create(:m_class, m_category_id: m_category.id, m_class_type_id: m_class_type.id) }
  let(:visitor) { FactoryBot.create(:visitor) }
  let(:booking_request) { FactoryBot.create(:booking_request, m_class_id: m_class.id, visitor_id: visitor.id) }
  let(:school_information) { FactoryBot.create(:school_information, booking_request_id: booking_request.id) }
  let(:school_class_info) { FactoryBot.create(:school_class_info, school_information: school_information, booking_request: booking_request) }
  let(:slot_booking) { FactoryBot.create(:slot_booking, booking_request_id: booking_request.id, start_time: DateTime.now, end_time: DateTime.now + 1.hour) }

  describe 'GET #index' do
    it 'will provide booking all data' do
      get :index
      expect(request.method).to eq('GET')
      expect(response).to have_http_status(200)
    end
  end

  describe 'POST #search_filter' do
    context 'when user is searching on index' do
      it 'will return all booking details when all search params are absent' do
        post :search_filter, params: {'school_name'=>'', 'm_category_id'=>'', 'm_class_type_id'=>'', 'm_class_id'=>'', 'reservation_from'=>'', 'reservation_to'=>'', 'reservation_status'=>[''], 'class_status'=>[''], 'person_in_charge'=>[''], 'preliminary_meeting_date_from'=>'', 'preliminary_meeting_date_to'=>'', 'rearrangement'=>['']}, format: :turbo_stream
        expect(request.method).to eq('POST')
        expect(response.content_type).to include('text/vnd.turbo-stream.html')
      end
    end

    context 'when user is searching on index using rservation' do
      it 'will return booking details when reservation from and reservation to are present' do
        booking_request
        post :search_filter, params: {school_name: school_information.school_name, m_category_id: '', m_class_type_id: '', m_class_id: '', reservation_from: "#{DateTime.now.strftime('%Y-%m-%d')}", reservation_to: "#{DateTime.now.strftime('%Y-%m-%d')}", reservation_status: [''], class_status: [''], person_in_charge: [''], preliminary_meeting_date_from: '', preliminary_meeting_date_to: '', rearrangement: ['']}, format: :turbo_stream
        expect(request.method).to eq('POST')
        expect(response.content_type).to include('text/vnd.turbo-stream.html')
      end

      it 'will return booking details when reservation from is present' do
        booking_request
        post :search_filter, params: {school_name: '', m_category_id: '', m_class_type_id: '', m_class_id: '', reservation_from: "#{DateTime.now.strftime('%Y-%m-%d')}", reservation_to: '', reservation_status: [''], class_status: [''], person_in_charge: [''], preliminary_meeting_date_from: '', preliminary_meeting_date_to: '', rearrangement: ['']}, format: :turbo_stream
        expect(request.method).to eq('POST')
        expect(response.content_type).to include('text/vnd.turbo-stream.html')
      end

      it 'will return booking details when reservation from is present' do
        booking_request
        post :search_filter, params: {school_name: '', m_category_id: '', m_class_type_id: '', m_class_id: '', reservation_to: "#{DateTime.now.strftime('%Y-%m-%d')}", reservation_from: '', reservation_status: [''], class_status: [''], person_in_charge: [''], preliminary_meeting_date_from: '', preliminary_meeting_date_to: '', rearrangement: ['']}, format: :turbo_stream
        expect(request.method).to eq('POST')
        expect(response.content_type).to include('text/vnd.turbo-stream.html')
      end
    end

    context 'when user is searching on index using person in charge' do
      it 'will return booking details when person in charge present' do
        booking_request
        post :search_filter, params: {school_name: '', m_category_id: '', m_class_type_id: '', m_class_id: '', reservation_to: '', reservation_from: '', reservation_status: [''], class_status: [''], person_in_charge: ['1 person'], preliminary_meeting_date_from: '', preliminary_meeting_date_to: '', rearrangement: ['']}, format: :turbo_stream
        expect(request.method).to eq('POST')
        expect(response.content_type).to include('text/vnd.turbo-stream.html')
      end
    end

    context 'when user is searching on index using class status' do
      it 'will return booking details when class status present' do
        booking_request
        post :search_filter, params: {school_name: '', m_category_id: '', m_class_type_id: '', m_class_id: '', reservation_to: '', reservation_from: '', reservation_status: [''], class_status: ['true'], person_in_charge: [''], preliminary_meeting_date_from: '', preliminary_meeting_date_to: '', rearrangement: ['']}, format: :turbo_stream
        expect(request.method).to eq('POST')
        expect(response.content_type).to include('text/vnd.turbo-stream.html')
      end
    end

    context 'when user is searching on index using class associated data' do
      it 'will return booking details when class name present' do
        booking_request
        post :search_filter, params: {school_name: '', m_category_id: '', m_class_type_id: '', m_class_id: m_class.id, reservation_to: '', reservation_from: '', reservation_status: [''], class_status: [''], person_in_charge: [''], preliminary_meeting_date_from: '', preliminary_meeting_date_to: '', rearrangement: ['']}, format: :turbo_stream
        expect(request.method).to eq('POST')
        expect(response.content_type).to include('text/vnd.turbo-stream.html')
      end

      it 'will return booking details when class type present' do
        booking_request
        post :search_filter, params: {school_name: '', m_category_id: '', m_class_type_id: m_class.m_class_type_id, m_class_id: '', reservation_to: '', reservation_from: '', reservation_status: [''], class_status: [''], person_in_charge: [''], preliminary_meeting_date_from: '', preliminary_meeting_date_to: '', rearrangement: ['']}, format: :turbo_stream
        expect(request.method).to eq('POST')
        expect(response.content_type).to include('text/vnd.turbo-stream.html')
      end

      it 'will return booking details when category present' do
        booking_request
        post :search_filter, params: {school_name: '', m_category_id: m_class.m_category_id, m_class_type_id: '', m_class_id: '', reservation_to: '', reservation_from: '', reservation_status: [''], class_status: [''], person_in_charge: [''], preliminary_meeting_date_from: '', preliminary_meeting_date_to: '', rearrangement: ['']}, format: :turbo_stream
        expect(request.method).to eq('POST')
        expect(response.content_type).to include('text/vnd.turbo-stream.html')
      end
    end

    context 'when user is searching on index using schol name' do
      it 'will return booking details when school name present' do
        booking_request
        post :search_filter, params: {school_name: school_information.school_name, m_category_id: '', m_class_type_id: '', m_class_id: '', reservation_to: '', reservation_from: '', reservation_status: [''], class_status: [''], person_in_charge: [''], preliminary_meeting_date_from: '', preliminary_meeting_date_to: '', rearrangement: ['']}, format: :turbo_stream
        expect(request.method).to eq('POST')
        expect(response.content_type).to include('text/vnd.turbo-stream.html')
      end
    end

    context 'when user is searching on index using rearrangements' do
      it 'will return booking details when rearrangements is booking date' do
        booking_request
        post :search_filter, params: {school_name: school_information.school_name, m_category_id: '', m_class_type_id: '', m_class_id: '', reservation_to: '', reservation_from: '', reservation_status: [''], class_status: [''], person_in_charge: [''], preliminary_meeting_date_from: '', preliminary_meeting_date_to: '', rearrangement: 'booking_date'}, format: :turbo_stream
        expect(request.method).to eq('POST')
        expect(response.content_type).to include('text/vnd.turbo-stream.html')
      end

      it 'will return booking details when rearrangements is preliminary meeting date' do
        booking_request
        post :search_filter, params: {school_name: school_information.school_name, m_category_id: '', m_class_type_id: '', m_class_id: '', reservation_to: '', reservation_from: '', reservation_status: [''], class_status: [''], person_in_charge: [''], preliminary_meeting_date_from: '', preliminary_meeting_date_to: '', rearrangement: 'preliminary_date'}, format: :turbo_stream
        expect(request.method).to eq('POST')
        expect(response.content_type).to include('text/vnd.turbo-stream.html')
      end
    end
  end

  describe 'PUT #school_information_edit' do
    context 'when user is editing on school' do
      it 'will return to index after updating values' do
        booking_request
        school_information
        put :school_information_edit, params: {school_name: 'Sasta School', postal_code: '243567', address: 'Tokyo', id: booking_request.id}
        expect(request.method).to eq('PUT')
        expect(response).to have_http_status(:found)
      end
    end
  end

  describe 'PUT #class_information_edit' do
    context 'when user is editing on class' do
      it 'will return to index after updating values' do
        booking_request
        school_information
        school_class_info
        put :class_information_edit, params: {total_classes: '10', total_people: '2', id: booking_request.id}
        expect(request.method).to eq('PUT')
        expect(response).to have_http_status(:found)
      end
    end
  end

  describe 'PUT #booking_request_edit' do
    context 'when user is editing on values' do
      it 'will return to index after updating memo value' do
        booking_request
        put :booking_request_edit, params: {memo: 'This is updated memo', id: booking_request.id}
        expect(request.method).to eq('PUT')
        expect(response).to have_http_status(:found)
      end
      it 'will return to index after updating zoom value' do
        booking_request
        put :booking_request_edit, params: {zoom: 'www.google.com', id: booking_request.id}
        expect(request.method).to eq('PUT')
        expect(response).to have_http_status(:found)
      end
      it 'will return to index after updating support value' do
        booking_request
        put :booking_request_edit, params: {support: 'This is updated support', id: booking_request.id}
        expect(request.method).to eq('PUT')
        expect(response).to have_http_status(:found)
      end
    end
  end

  describe 'PUT #calendar_slot_edit' do
    context 'when user is editing on calendar' do
      it 'will return to index after updating values' do
        booking_request
        school_information
        school_class_info
        slot_booking
        put :calendar_slot_edit, params: {grade: '10', class: '2', id: booking_request.id, total_nu_of_participating_students: '67', slot_id: slot_booking.id}
        expect(request.method).to eq('PUT')
        expect(response).to have_http_status(:found)
      end
    end
  end

  describe 'PUT #booking_memo_support_edit' do
    context 'when user is editing on booking request' do
      it 'will return to index after updating values' do
        booking_request
        put :booking_memo_support_edit, params: {memo: 'This is the updated memo value', support: 'New Support', booking_id: booking_request.id}
        expect(request.method).to eq('PUT')
        expect(response).to have_http_status(:found)
      end
    end
  end

  describe 'PUT #approve_slot' do
    context 'when user is editing on slots' do
      it 'will return to index after updating values' do
        booking_request
        school_information
        school_class_info
        slot_booking
        put :approve_slot, params: {priority: '1', application_id: booking_request.booking_id}
        expect(request.method).to eq('PUT')
        expect(response).to have_http_status(:found)
      end

      it 'will return to index after updating values' do
        booking_request
        school_information
        school_class_info
        slot_booking
        put :approve_slot, params: {priority: '2', application_id: booking_request.booking_id}
        expect(request.method).to eq('PUT')
        expect(response).to have_http_status(:found)
      end
    end
  end

  describe 'PUT #user_selection_edit' do
    context 'when user is editing on user selection' do
      it 'will return to index after updating values' do
        booking_request
        school_information
        school_class_info
        slot_booking
        put :user_selection_edit, params: {support: 'New Support', id: booking_request.id, slot_id: slot_booking.id, user_selection: [1]}
        expect(request.method).to eq('PUT')
        expect(response).to have_http_status(:found)
      end
    end
  end

  describe 'GET #edit' do
    context 'when user is editing' do
      it 'will return to index after updating values' do
        booking_request
        school_information
        school_class_info
        slot_booking
        FactoryBot.create_list(:m_calendar, 10, user_admin_id: 1)
        FactoryBot.create(:shokuiku_otp, visitor_id: booking_request.visitor_id)
        FactoryBot.create(:shokuiku_common_setting)
        get :edit, params: {id: booking_request.id}
        expect(request.method).to eq('GET')
        expect(response).to have_http_status(:ok)
      end
    end
  end

  describe 'GET #show' do
    context 'when user is on show' do
      it 'will show all partials with values' do
        booking_request
        school_information
        school_class_info
        slot_booking
        FactoryBot.create_list(:m_calendar, 10, user_admin_id: 1)
        FactoryBot.create(:shokuiku_otp, visitor_id: booking_request.visitor_id)
        get :show, params: {id: booking_request.id}
        expect(request.method).to eq('GET')
        expect(response).to have_http_status(:ok)
      end
    end
  end
end
