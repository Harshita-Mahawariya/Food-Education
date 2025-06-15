module ActiveModel
  class Errors
    def full_messages
      # Map error objects to their full message strings
      messages = map do |error|
        attribute = error.attribute
        message = error.message

        if attribute == :base
          message
        else
          attr_name = I18n.t("activerecord.attributes.#{@base.class.name.underscore}.#{attribute}", default: attribute.to_s.humanize)
          "#{attr_name} #{message}"
        end
      end

      # Join messages with the Japanese conjunction
      messages.join(I18n.t("activerecord.errors.messages.conjunction", default: " および "))
    end
  end
end
