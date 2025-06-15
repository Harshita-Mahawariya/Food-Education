# FriendlyId setup with custom slug normalization (Moin 14/02/2025)
module FriendlySluggable
  extend ActiveSupport::Concern
  included do
    extend FriendlyId

    # %i[ ] Non-interpolated Array of symbols, separated by whitespace
    friendly_id :slug_source, use: %i[slugged history]

    # Flag to indicate if the slug needs regeneration
    attr_accessor :slug_needs_update

    # Callback to check if slug needs update
    before_validation :check_for_slug_update, if: -> { send("#{slug_source}_changed?") }

    # FriendlyId: Determines when to generate a new slug
    def should_generate_new_friendly_id?
      slug_needs_update || slug.blank?
    end

    # Ensure Japanese characters are properly included in slugs (Moin 14/02/2025)
    # The normal form KD (NFKD) will apply the compatibility decomposition, i.e. replace all compatibility characters with their equivalents.
    def normalize_friendly_id(input)
      input.to_s.unicode_normalize(:nfkd).tr(' ', '-')
    end

    private

    # Check if the category_name has changed and set the flag to regenerate the slug
    def check_for_slug_update
      self.slug_needs_update = true
    end
  end
end
