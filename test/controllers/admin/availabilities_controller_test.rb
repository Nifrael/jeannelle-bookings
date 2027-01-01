require "test_helper"

class Admin::AvailabilitiesControllerTest < ActionDispatch::IntegrationTest
  def setup
    sign_in therapists(:admin)
  end

  test "admin can create an availability" do
    assert_difference "Availability.count", 1 do
      post admin_availabilities_url, params: { availability: {
        speciality_id: specialities(:one).id,
        starts_at: "2027-03-15 10:00",
        ends_at: "2027-03-15 11:00"
      } }
    end

    assert_redirected_to admin_dashboard_index_url
  end
end