# A customer-facing tracking step. Many StoreMate warehouses map to one step
# (e.g. several "China: …" warehouses → "Warenlager China"). Titles, descriptions
# and the rough ETA are stored per locale; `position` orders the stepper; `visual`
# selects which sprite/animation the tracker renders.
class WarehouseStep < ApplicationRecord
  include LocalizedAttribute

  VISUALS = %w[factory warehouse transit out_for_delivery delivered generic].freeze

  has_many :warehouse_mappings, dependent: :nullify

  localized_attribute :title
  localized_attribute :description
  localized_attribute :eta_text

  validates :position, presence: true, numericality: { only_integer: true }
  validates :visual, inclusion: { in: VISUALS }
  validate :title_present

  scope :ordered, -> { order(:position, :id) }

  private

  def title_present
    values = self[:title] || {}
    errors.add(:title, :blank) if values.values.none?(&:present?)
  end
end
