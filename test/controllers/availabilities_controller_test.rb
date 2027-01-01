require "test_helper"

class AvailabilitiesControllerTest < ActionDispatch::IntegrationTest
  test "visitors see the hours of the course" do
    Availability.create!(
      therapist: therapists(:therapist),
      speciality: specialities(:one),
      starts_at: Time.zone.local(2027, 3, 15, 10, 0),
      ends_at: Time.zone.local(2027, 3, 15, 11, 0)
    )
    get therapist_availabilities_url(therapists(:therapist))

    assert_response :success
    assert_includes response.body, "10:00 - 11:00"
    assert_includes response.body, "15 mars 2027"
  end

  test "visitors do not see a cancelled course" do
    Availability.create!(
      therapist: therapists(:therapist),
      speciality: specialities(:one),
      starts_at: Time.zone.local(2027, 3, 15, 10, 0),
      ends_at: Time.zone.local(2027, 3, 15, 11, 0),
      cancelled_at: Time.zone.local(2027, 3, 15, 9, 0)
    )
    get therapist_availabilities_url(therapists(:therapist))

    assert_response :success
    assert_not_includes response.body, "10:00 - 11:00"
    assert_not_includes response.body, "15 mars 2027"
  end
end
