//SPDX-License-Identifier: MIT
pragma solidity ^0.8.13; 

contract UrbanMoveTaxi { 

    //Store the total number of bookings
    uint public bookingCounter; 

    //Store each passenger's wallet address
    mapping (uint => address) public passengers; 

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
    
}