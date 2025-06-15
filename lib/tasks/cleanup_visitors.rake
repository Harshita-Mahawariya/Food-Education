namespace :admin do
  desc 'Delete visitors who do not have any booking or temporary booking requests and were created more than 24 hours ago'
  task cleanup_visitors: :environment do
    cutoff_time = 24.hours.ago

    Visitor.where('created_at < ?', cutoff_time).find_each do |visitor|
      if visitor.booking_requests.empty? && visitor.temp_booking_requests.empty?
        puts "Deleting Visitor ##{visitor.id} (created at #{visitor.created_at}) as it has no booking or temporary booking requests."
        visitor.destroy
      else
        puts "Keeping Visitor ##{visitor.id} because it has associated booking or temporary booking requests."
      end
    end

    puts 'Visitor cleanup completed.'
  end
end

# Important point:
# For testing purpose run this cammand: bundle exec rake admin:cleanup_visitors
