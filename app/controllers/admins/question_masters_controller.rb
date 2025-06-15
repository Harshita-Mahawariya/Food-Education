# QuestionMastersController.
class Admins::QuestionMastersController < Admins::BaseController
  add_breadcrumb I18n.t('dashboards.index'), :root_url, title: I18n.t('back_to_home_page')
  add_breadcrumb I18n.t('admins.question_masters.list') # breadcrumb fixing as per project theme requirements

  def index
    @m_classes = MClass.where(status: true)
    @question_masters = QuestionMaster.includes(:question_type, :m_classes).where(status: true)
  end

  def map_questions_with_classes
    return handle_blank_classes if question_master_m_classes_params.blank?

    # Fetch all relevant QuestionMaster records in one query
    question_masters = QuestionMaster.where(id: question_master_m_classes_params.keys)

    question_master_m_classes_params.each do |id, m_class_ids|
      question_master = question_masters.find { |qm| qm.id.to_s == id.to_s }

      if question_master
        question_master.m_class_ids = m_class_ids
        unless question_master.save
          flash[:alert] = I18n.t('admins.question_masters.update_failed')
          return redirect_to admins_question_masters_path
        end
      else
        flash[:alert] = I18n.t('admins.question_masters.not_found')
        return redirect_to admins_question_masters_path
      end
    end

    flash[:notice] = I18n.t('admins.question_masters.successfully_updated')
    redirect_to admins_question_masters_path
  end

  private

  def handle_blank_classes
    flash[:alert] = I18n.t('admins.question_masters.select_atleast_one_class')
    redirect_to admins_question_masters_path
  end

  def question_master_m_classes_params
    permitted = {}
    if params[:question_masters].present?
      params.require(:question_masters).each do |id, question_params|
        permitted[id.to_i] = question_params[:m_class_ids]
      end
    end
    permitted
  end
end
