class Notice < ApplicationRecord
  # ── Constants ──────────────────────────────────────────────
  CATEGORIES = %w[General Event Job Other].freeze

  # ── Validations ────────────────────────────────────────────
  validates :title,       presence: true, length: { maximum: 100 }
  validates :body,        presence: true, length: { maximum: 500 }
  validates :author_name, presence: true
  validates :category,    presence: true, inclusion: { in: CATEGORIES }

  # ── Scopes ─────────────────────────────────────────────────
  scope :ordered,      -> { order(pinned: :desc, created_at: :desc) }
  scope :by_category,  ->(cat) { where(category: cat) if cat.present? }
end