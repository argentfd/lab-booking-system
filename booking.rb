class Booking
  attr_reader :user, :resource, :status

  def initialize(user, resource)
    if !resource.available?
      raise "Resource already booked!"
    end

    @user = user
    @resource = resource
    @status = "active"

    resource.booked = true
  end

  def cancel
    @status = "cancelled"
    @resource.booked = false
  end
end