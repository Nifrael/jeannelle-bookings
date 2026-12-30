require "test_helper"

class Admin::AccessTest < ActionDispatch::IntegrationTest
  test "visitor is redirected to login from the new therapist page" do
    get new_admin_therapist_url
    assert_redirected_to new_therapist_session_url
  end

  test "visitor is redirected to login from the new speciality page" do
    get new_admin_speciality_url
    assert_redirected_to new_therapist_session_url
  end

  test "visitor is redirected to login from the new availability page" do
    get new_admin_availability_url
    assert_redirected_to new_therapist_session_url
  end
end
