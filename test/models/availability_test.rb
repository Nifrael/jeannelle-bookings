# test/models/availability_test.rb
require 'test_helper'

class AvailabilityTest < ActiveSupport::TestCase
  fixtures :therapists, :availabilities

  def setup
    @valid_availability = availabilities(:one)
  end

  test 'is valid with all its attributes' do
    assert @valid_availability.valid?
  end

  test 'is invalid without a therapist' do
    @valid_availability.therapist = nil
    assert_not @valid_availability.save, "Saved the availability without a therapist"
  end

  test 'is invalid if end_time is before start_time' do
    @valid_availability.end_time = Time.zone.parse('09:00')
    assert_not @valid_availability.valid?
    # assert_includes @valid_availability.errors[:end_time], "doit être après l'heure de début"
  end

  test 'is invalid if start_time is equal to end_time' do
    @valid_availability.start_time = Time.zone.parse('2024-10-07 10:00:00')
    @valid_availability.end_time = Time.zone.parse('2024-10-07 09:00:00')
    assert_not @valid_availability.valid?
    # assert_includes @valid_availability.errors[:end_time], "doit être après l'heure de début"
  end

  test "is invalid if ends_at is equal to starts_at" do
    time = Time.current
    @valid_availability.starts_at = time
    @valid_availability.ends_at = time
    assert_not @valid_availability.valid?
    assert_includes @valid_availability.errors[:ends_at], "doit être après l'heure de début du créneau."
  end

  test "is invalid without a starting date" do
    @valid_availability.starts_at = nil
    assert_not @valid_availability.valid?
    assert @valid_availability.errors.added?(:starts_at, :blank)
  end

  test "is invalid without a ending date" do
    @valid_availability.ends_at = nil
    assert_not @valid_availability.valid?
    assert @valid_availability.errors.added?(:ends_at, :blank)
  end

  test "is invalid without a max_attendance" do
    @valid_availability.max_attendance = nil
    assert_not @valid_availability.valid?
    assert @valid_availability.errors.added?(:max_attendance, :blank)
  end

  test "is invalid with zero places" do
    @valid_availability.max_attendance = 0
    assert_not @valid_availability.valid?
    assert @valid_availability.errors.of_kind?(:max_attendance, :greater_than)
  end

  test "copies the number of places from its speciality" do
    availability = Availability.create!(
      therapist: therapists(:therapist),
      speciality: specialities(:one),
      starts_at: Time.zone.local(2027, 3, 15, 10, 0),
      ends_at: Time.zone.local(2027, 3, 15, 11, 0)
    )

    assert_equal specialities(:one).default_max_attendance, availability.max_attendance
  end

  test "keeps the number of places chosen by hand" do
    availability = Availability.create!(
      therapist: therapists(:therapist),
      speciality: specialities(:one),
      starts_at: Time.zone.local(2027, 3, 15, 10, 0),
      ends_at: Time.zone.local(2027, 3, 15, 11, 0),
      max_attendance: 5
    )

    assert_equal availability.max_attendance, 5
  end
end
