require "test_helper"

class TherapistTest < ActiveSupport::TestCase

  def setup
    @therapist = Therapist.new(
      first_name: "Lol",
      last_name: "Empty",
      email: "empty@example.com",
      password: "123456"
    )
  end

  test "is valid witl all its attributes" do
    assert @therapist.valid?
  end

  test "should not save therapist without first_name" do
    @therapist.first_name = nil
    assert_not @therapist.save, "Saved the therapist without a first_name"
  end

  test "should not save therapist without last_name" do
    @therapist.last_name = nil
    assert_not @therapist.save, "Saved the therapist without a last_name"
  end

  test "should not save therapist without email" do
    @therapist.email = nil
    assert_not @therapist.save, "Saved the therapist without email"
  end

  test "should not save therapist without password" do
    @therapist.password = nil
    assert_not @therapist.save, "Saved the therapist without password"
  end

  test "should assign default role when none is provided" do
    @therapist.save
    assert_equal "therapist", @therapist.role, "Therapist was not assigned the default role"
  end
end
