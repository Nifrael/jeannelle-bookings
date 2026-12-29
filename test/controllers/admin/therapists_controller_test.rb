require "test_helper"

class Admin::TherapistsControllerTest < ActionDispatch::IntegrationTest
  def setup
    sign_in therapists(:admin)
  end

  test "admin cannot update another admin" do
    other_admin = therapists(:admin2)
    patch admin_therapist_url(other_admin), params: { therapist: { first_name: "Pirate" } }

    assert_redirected_to root_url
    assert_not_equal "Pirate", other_admin.reload.first_name
  end

  test "admin cannot delete another admin" do
    assert_no_difference "Therapist.count" do
      other_admin = therapists(:admin2)
      delete admin_therapist_url(id: other_admin.id)
    end
    assert_redirected_to root_url
  end

  test "admin can update a therapist" do
    therapist = therapists(:therapist)
    patch admin_therapist_url(therapist), params: { therapist: { first_name: "Nouveau" } }

    assert_redirected_to admin_dashboard_index_url
    assert_equal "Nouveau", therapist.reload.first_name
  end
end
