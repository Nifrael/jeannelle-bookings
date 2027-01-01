class Availability < ApplicationRecord
  belongs_to :therapist
  belongs_to :speciality

  validates :starts_at, :ends_at, presence: true
  validate :validate_time
  validate :ends_at_after_starts_at

  scope :not_cancelled, -> { where(cancelled_at: nil) }

  private

  def validate_time
    return if start_time.blank? || end_time.blank?

    if self.start_time >= self.end_time
      errors.add(:end_time, "doit être postérieure à l'heure de début du créneau.")
    end
  end

  def ends_at_after_starts_at
    return if starts_at.blank? || ends_at.blank?

    if starts_at >= ends_at
      errors.add(:ends_at, "doit être après l'heure de début du créneau.")
    end
  end
end
