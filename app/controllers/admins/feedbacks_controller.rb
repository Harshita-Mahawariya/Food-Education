# FeedbacksController
# Controller for managing feedbacks in the Admin panel.
# Admins can view, update, and manage feedback-related data.
class Admins::FeedbacksController < Admins::BaseController
  add_breadcrumb I18n.t('dashboards.index'), :root_url, title: I18n.t('back_to_home_page')
  before_action :set_feedback, only: %i[show update]

  def update
    if @feedback.update(feedback_params)
      redirect_to admins_feedback_path(@feedback)
      flash[:notice] = t('feedback.success')
    else
      flash[:notice] = t('feedback.failure')
    end
  end

  private

  # Fetches feedback based on the provided ID.
  # Includes associated models to optimize queries and reduce N+1 problems.
  def set_feedback
    feedback = Feedback.includes(:booking_request, :school_information, :m_class, :m_category).find_by(id: params[:id])
    @slot_bookings = feedback.booking_request.slot_bookings.order(:priority)
    @booking_request = feedback.booking_request
    @feedback = feedback
    add_breadcrumb I18n.t('admins.reservations.index'), admins_reservations_path
    add_breadcrumb I18n.t('admins.feedbacks.show')
  end

  # Strong parameters to allow only permitted attributes for feedback updates.
  def feedback_params
    params.require(:feedback).permit(:content, :status, :opinion, :allow_admin_to_display)
  end
end
