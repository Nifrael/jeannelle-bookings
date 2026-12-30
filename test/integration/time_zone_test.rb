require "test_helper"

class TimeZoneTest < ActiveSupport::TestCase
  test "un cours à 10 h en hiver correspond à 9 h UTC" do
    course_time = Time.zone.local(2026, 1, 15, 10, 0)

    assert_equal Time.utc(2026, 1, 15, 9, 0), course_time
  end

  test "un cours à 10 h en été correspond à 8 h UTC" do
    course_time = Time.zone.local(2026, 7, 15, 10, 0)

    assert_equal Time.utc(2026, 7, 15, 8, 0), course_time
  end
end
