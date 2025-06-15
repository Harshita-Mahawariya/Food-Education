require 'rails_helper'

RSpec.describe MCalendar, type: :model do
  let(:admin) { UserAdmin.create(email: 'admin@example.com', password: 'password123') }
  let(:valid_mcalendar) { MCalendar.create(set_date: "2024-10-01", set_month: "10-2024", is_am: true, is_pm: true, user_admin_id: admin.id) }

  describe 'associations' do
    it { should belong_to(:user_admin).optional }
  end

  describe 'validations' do
    it 'is valid if attributes are present' do
      expect(valid_mcalendar.valid?).to be_truthy
    end
    it 'is invalid if any attribute is absent' do
      valid_mcalendar = MCalendar.create(set_month: "10-2024", is_am: true, user_admin_id: admin.id)
      expect(valid_mcalendar.invalid?).to be_truthy
    end
  end
end
