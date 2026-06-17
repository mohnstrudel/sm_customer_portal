# Stores a per-locale string in a jsonb column, e.g. {"de" => "...", "en" => "..."}.
# `localized_attribute :title` gives:
#   - `title`           → the value for the current I18n locale (with de/en fallback)
#   - `title_de` / `title_en` (per available locale) → read/write that locale
module LocalizedAttribute
  extend ActiveSupport::Concern

  class_methods do
    def localized_attribute(name)
      define_method(name) do
        values = self[name] || {}
        values[I18n.locale.to_s].presence ||
          values["de"].presence ||
          values["en"].presence ||
          values.values.find(&:present?)
      end

      I18n.available_locales.each do |locale|
        key = locale.to_s

        define_method("#{name}_#{key}") { (self[name] || {})[key] }

        define_method("#{name}_#{key}=") do |value|
          self[name] = (self[name] || {}).merge(key => value.to_s)
        end
      end
    end
  end
end
