// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q146: Decentralized credit scoring system.
// Line-by-line comments are included for learning.
contract CreditScoringStub {
    mapping(address => uint256) public score;

    event Scored(address indexed user, uint256 score);

    function setScore(address user, uint256 value) external {
        // Set credit score for a user.
        score[user] = value;
        emit Scored(user, value);
    }
}
