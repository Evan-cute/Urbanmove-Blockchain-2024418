//SPDX-License-Identifier: MIT
pragma solidity ^0.8.13; 

contract UrbanMoveTaxi { 

    //Store the total number of bookings
    uint public bookingCounter; 

    //Store each passenger's wallet address
    mapping (uint => address) public passengers; 

    // Stores the driver's wallet address
    mapping (uint => address) public drivers;

    // Store the fare for each booking
    mapping (uint => uint) public fares; 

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

    }
     // Allow a driver to accept a passenger's booking
        function acceptBooking(uint bookingId) public{ 

            // Check that the booking exists
            require(
                passengers[bookingId] != address(0),
                "Booking does not exist"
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
        }
        // Compiete the journey and release payment to the driver
        function completeJourney(uint bookingId) public { 

            // Check that the booking exist
            require(
                passengers[bookingId] != address(0),
                "Booking does not exit"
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

            //send the payment to the driver
            (bool success, ) = payable(msg.sender).call{value: payment}("");

            // Check that the payment was successful 
            require( success, "Payment failed");

        }
        
        // Allow a passenger to cancel an unaccepted booking
        function cancelbooking (uint bookingId) public{

            // Check that the booking exists
            require(
                passengers [bookingId] == msg.sender,
                "Only the passenger can cancel"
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

            //Refund the passenger
            (bool success, ) = payable(msg.sender).call{value: refund} (""); 

            require (success, "reufnd failed"); 
        }
    
}