require "test_helper"

class TherapistsControllerTest < ActionDispatch::IntegrationTest

  test "therapist cannot edit another therapist" do 
    sign_in therapists(:therapist)
    get edit_therapist_url(therapists(:therapist2))
    assert_redirected_to root_url
    assert flash[:alert].present?
  end

  test "visitor is redirected to login when searching a therapist who doesn't exist" do 
    get therapist_url(id: 9999)
    assert_redirected_to new_therapist_session_url
    assert flash[:alert].present?
  end
end
