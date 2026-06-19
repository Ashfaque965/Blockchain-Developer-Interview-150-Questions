// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q114: Rentable storage system.
// Line-by-line comments are included for learning.
contract RentableStorage {
    mapping(address => uint256) public rentedUntil;

    event Rented(address indexed user, uint256 until);

    function rent(uint256 duration) external payable {
        // Rent storage for a duration.
        rentedUntil[msg.sender] = block.timestamp + duration;
        emit Rented(msg.sender, rentedUntil[msg.sender]);
    }
}
