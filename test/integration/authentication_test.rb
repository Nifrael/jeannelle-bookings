require "test_helper"

class AuthenticationTest < ActionDispatch::IntegrationTest
  def setup
    @therapist = Therapist.create!(
      first_name: "Lol",
      last_name: "Empty",
      email: "login@example.com",
      password: "correct-password"
    )
  end

  test "therapist logs in with the correct password" do
    post therapist_session_url, params: {
      therapist: { email: @therapist.email, password: "correct-password" }
    }
    assert_redirected_to root_url

    get therapists_dashboard_dashboard_index_url
    assert_response :success
  end

  test "therapist logs out" do
    sign_in @therapist

    delete destroy_therapist_session_url

    get therapists_dashboard_dashboard_index_url
    assert_redirected_to new_therapist_session_url
  end

  test "therapist cannot log in with a wrong password" do
    post therapist_session_url, params: {
      therapist: { email: @therapist.email, password: "wrong-password" }
    }
    assert_response 422
    assert_select "[role=alert]", text: "Email ou mot de passe incorrect."

    get therapists_dashboard_dashboard_index_url
    assert_redirected_to new_therapist_session_url
  end
end
