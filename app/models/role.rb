# Role Model
class Role < ApplicationRecord
  self.abstract_class = true
  self.table_name = 'roles'
  connects_to database: { writing: :admin }
  has_and_belongs_to_many :admins, join_table: :admins_roles
  belongs_to :resource, polymorphic: true, optional: true
  validates :resource_type, inclusion: { in: Rolify.resource_types }, allow_nil: true
  scopify
  scope :recent, -> { order(updated_at: :desc) }
end
