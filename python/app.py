# Urban Taxi Services
# Simple taxi booking application

print (" -- Urban Taxi Services -- ")

print ("Welcome to Urban Taxi Services!")

passenger_name = input("Please enter your name: ")
pickup_location = input("Please enter your pickup location: ")
destination = input("Please enter your destination: ")

# Generate a simple booking ID
booking_id = 1

# Set the initial booking status
booking_status = "Requested"

# ask for estimeted journey distance
distance = float(input("Please enter the estimated journey distance in kilometers: "))

#Calculate estimated fare ($3 starting fare + 2$ per km)
fare = 3 + (distance * 2)

print("\n -- Booking Details -- ")
print("Booking ID: ", booking_id)
print("Booking Status: ", booking_status)
print("Passenger Name: ", passenger_name)
print("Pickup Location: ", pickup_location)
print("Destination: ", destination)
print("Estimated Journey Distance: ", distance, "km")
print("Estimated Fare: $", round(fare, 2))

confirmation = input("\nDo you want to confirm your booking? (yes/no): ")

if confirmation.lower() == "yes":
    booking_status = "Confirmed"
    print("\nYour booking has been confirmed!")
else:
    booking_status = "Cancelled"
    print("\nYour booking has been cancelled.")

print("Final Booking Status: ", booking_status)

print("\nYour taxi booking has been created successfully! Thank you for choosing Urban Taxi Services.")