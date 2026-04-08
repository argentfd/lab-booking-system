require "minitest/autorun"
require_relative "../user"
require_relative "../resource"
require_relative "../booking"

class BookingTest < Minitest::Test
  def setup
    @user = User.new(1, "Abel", "student")
    @resource = Resource.new(1, "Microscope", "lab")
  end

  def test_booking_success
    booking = Booking.new(@user, @resource)
    assert_equal "active", booking.status
  end

  def test_booking_fail_if_taken
    Booking.new(@user, @resource)

    assert_raises(RuntimeError) do
      Booking.new(@user, @resource)
    end
  end

  def test_cancel_booking
    booking = Booking.new(@user, @resource)
    booking.cancel
    assert_equal "cancelled", booking.status
  end
end