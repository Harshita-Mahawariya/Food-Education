Rails.application.routes.draw do
  root to: "admins/dashboard#index"
  get "dashboard", to: "dashboard#index"
  devise_for :user_admins, class_name: "UserAdmin", path: "admins", controllers: {
    sessions: "admins/sessions"
  }
  namespace :admins do
    resources :m_categories, path: "m-categories"
    resources :feedbacks, only: [:index, :show, :update]
    resources :m_calendars, path: "m-calendars", only: [ :index, :new, :create, :edit, :update ] do
      collection do
        get "/edit", to: "m_calendars#edit", as: :edit
        patch "update", to: "m_calendars#update", as: :update
        post :bulk_export
        get :bulk_export
        get :import
        post :import
        get :download_sample_file
      end
    end
    resources :m_classes, path: "m-classes" do
      collection do
        patch "/sort/:id", action: :sort_attachments, as: :sort_attachments
        delete "/delete_image/:id/:attch_id", to: "m_classes#delete_attachment", as: :delete_attachment
      end
    end
    resources :question_masters, path: "question-masters", only: [ :index ] do
      collection do
        post "map-questions-with-classes", to: "question_masters#map_questions_with_classes"
      end
    end
    resources :reservations, only: [:edit, :update, :index, :show] do
      collection do
        post "search-filter", to: "reservations#search_filter"
        put "school-information-edit", to: 'reservations#school_information_edit'
        put "class-information-edit", to: 'reservations#class_information_edit'
        put "booking-request-edit", to: 'reservations#booking_request_edit'
        put 'calendar-slot-edit', to: 'reservations#calendar_slot_edit'
        put 'booking-memo-support-edit', to: 'reservations#booking_memo_support_edit'
        put 'approve-slot', to: 'reservations#approve_slot'
        put 'user-selection-edit', to: 'reservations#user_selection_edit'
      end
    end
  end

  # Health check route for uptime monitoring
  get "up" => "rails/health#show", as: :rails_health_check
end
