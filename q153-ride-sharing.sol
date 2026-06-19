// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q153: Decentralized ride-sharing platform stub.
// Line-by-line comments are included for learning.
contract RideSharingStub {
    event RideOffered(address indexed driver, string route);

    function offerRide(string calldata route) external {
        // Offer a ride with a route description.
        emit RideOffered(msg.sender, route);
    }
}
