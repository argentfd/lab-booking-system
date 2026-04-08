require_relative "user"
require_relative "resource"
require_relative "booking"

# create users
user1 = User.new(1, "Abel", "student")
user2 = User.new(2, "Sara", "assistant")

# create resources
res1 = Resource.new(1, "Microscope", "lab")
res2 = Resource.new(2, "Laptop", "tech")

# create booking
booking1 = Booking.new(user1, res1)
puts "Booking 1 created"

# try conflicting booking
begin
  booking2 = Booking.new(user2, res1)
rescue => e
  puts "Error: #{e}"
end

# cancel booking
booking1.cancel
puts "Booking cancelled"

# try again after cancel
booking3 = Booking.new(user2, res1)
puts "Booking 3 created after cancellation"