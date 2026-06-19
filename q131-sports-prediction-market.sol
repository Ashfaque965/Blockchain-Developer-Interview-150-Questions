// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q131: Prediction market for sports events stub.
// Line-by-line comments are included for learning.
contract SportsPredictionMarket {
    mapping(address => uint256) public bets;

    event BetPlaced(address indexed user, uint256 amount);

    function bet() external payable {
        // Place a bet on a sports outcome.
        bets[msg.sender] += msg.value;
        emit BetPlaced(msg.sender, msg.value);
    }
}
