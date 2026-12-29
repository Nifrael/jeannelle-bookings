require "test_helper"

class DashboardControllerTest < ActionDispatch::IntegrationTest
  test "login page is displayed" do
    get new_therapist_session_url
    assert_response :success
  end

  test "visitor is redirected to login from the therapist dashboard" do
    get therapists_dashboard_dashboard_index_url
    assert_redirected_to new_therapist_session_url
  end

  test "visitor is redirected to login from the admin dashboard" do
    get admin_dashboard_index_url
    assert_redirected_to new_therapist_session_url
  end

  test "therapist sees her dashboard" do
    sign_in therapists(:therapist)
    get therapists_dashboard_dashboard_index_url
    assert_response :success
  end

  test "therapist cannot see the admin dashboard" do
    sign_in therapists(:therapist)
    get admin_dashboard_index_url
    assert_redirected_to root_url
  end

  test "admin sees the admin dashboard" do
    sign_in therapists(:admin)
    get admin_dashboard_index_url
    assert_response :success
  end
end
