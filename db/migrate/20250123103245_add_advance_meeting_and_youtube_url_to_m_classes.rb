class AddAdvanceMeetingAndYoutubeUrlToMClasses < ActiveRecord::Migration[8.0]
  def change
    add_column :m_classes, :advance_meeting, :boolean
    add_column :m_classes, :youtube_url, :string
  end
end
