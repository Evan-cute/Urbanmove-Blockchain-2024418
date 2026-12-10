//SPDX-License-Identifier: MIT
pragma solidity ^0.8.13; 

contract UrbanMoveTaxi { 

    // Defines the different stages of a taxi booking
    enum BookingStatus{
        Requested,
        Accepted,
        Completed, 
        Cancelled
    }

    //Store the total number of bookings
    uint public bookingCounter; 

    //Store each passenger's wallet address
    mapping (uint => address) public passengers; 

    // Stores the driver's wallet address
    mapping (uint => address) public drivers;

    // Store the fare for each booking
    mapping (uint => uint) public fares; 

    // Stores the statues of each booking
    mapping(uint => BookingStatus) public bookingStatuses;

    // Allow a passenger to book a taxi and pay a fare
    function bookTaxi () public payable{

        //The passenger must send more than zero Ethen
        require (msg.value > 0, " Fare must be greater than zero"); 

        //Create a new booking number
        bookingCounter++; 

        //Record the passenger's wallet address
        passengers[bookingCounter] = msg.sender; 

        // Record the fair paid by the passenger
        fares[bookingCounter] = msg.value;

        // Sets the new booking statues to requested
        bookingStatuses[bookingCounter] = BookingStatus.Requested;

    }
     // Allow a driver to accept a passenger's booking
        function acceptBooking(uint bookingId) public{ 

            // Check that the booking exists
            require(
                passengers[bookingId] != address(0),
                "Booking does not exist"
            );

            // Check that the booking is still available for acceptance
            require(
                bookingStatuses[bookingId] == BookingStatus.Requested,
                "Booking is not available"
            );

            // Check that the booking has not already been accepted
            require(
                drivers[bookingId] == address (0),
                "Booking already accepted"
            );

            // The passenger cannot accept their own booking
            require(
                msg.sender != passengers[bookingId],
                "Passenger cannot be the driver"
            );

            //Record the driver's wallet address
            drivers[bookingId] = msg.sender;

            // Updates the booking statues to Accepted
            bookingStatuses[bookingId] = BookingStatus.Accepted;
        }

        // Compiete the journey and release payment to the driver
        function completeJourney(uint bookingId) public { 

            // Check that the booking exist
            require(
                passengers[bookingId] != address(0),
                "Booking does not exit"
            );

             // Checks that the driver has accepted the booking
            require(
                bookingStatuses[bookingId] == BookingStatus.Accepted,
                "Booking has not been accepted"
            );


            // Only the assigned driver can complete the journey
            require(
                drivers[bookingId] == msg.sender,
                "Only the assigned driver can complete the journey"
            ); 

            // Get the fare for this booking
            uint payment = fares[bookingId]; 

            // Check that the payment is available
            require(payment > 0, " No Payment Available" );

            // Clear the stored fare before sending error
            fares[bookingId] = 0; 

            // Updates tje booking sttaues to be Completed
            bookingStatuses [ bookingId] = BookingStatus.Completed;

            //send the payment to the driver
            (bool success, ) = payable(msg.sender).call{value: payment}("");

            // Check that the payment was successful 
            require( success, "Payment failed");

        }

        // Allow a passenger to cancel an unaccepted booking
        function cancelBooking (uint bookingId) public{

            // Check that the booking exists
            require(
                passengers [bookingId] == msg.sender,
                "Only the passenger can cancel"
            ); 

             // Ensures that only requested bookings can be cancelled
            require(
                bookingStatuses[bookingId] == BookingStatus.Requested,
                "Only requested bookings can be cancelled"
            );

            // Check that no driver has accepted
            require(
                drivers[bookingId] == address(0),
                "Booking already accepted"
            ); 

            // Get the passenger's refund
            uint refund = fares[bookingId]; 

            //Clear the fare before sending the refund
            fares[bookingId] = 0; 

            // Updates the booking statues to Cancelled
            bookingStatuses[bookingId] = BookingStatus.Cancelled;

            //Refund the passenger
            (bool success, ) = payable(msg.sender).call{value: refund} (""); 

            require (success, "reufnd failed"); 
        }
    
}