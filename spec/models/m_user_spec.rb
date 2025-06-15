require 'rails_helper'
require 'spec_helper'

RSpec.describe MUser, type: :model do
  let(:admin) { UserAdmin.create(email: 'admin@example.com', password: 'password123') }
  let(:m_user) { MUser.create(name: 'John Doe', created_by: admin.id, updated_by: admin.id) }

  # Removed unnecessary cases that were not in used after user admin integration

  describe 'validations' do
    it 'is valid if name present' do
      expect(m_user.valid?).to be_truthy
    end
    it 'is invalid if name is same' do
      MUser.create(name: 'John Doe', created_by: admin.id, updated_by: admin.id)
      expect(m_user.invalid?).to be_truthy
    end
  end
end
