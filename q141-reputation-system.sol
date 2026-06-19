// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q141: Decentralized reputation system.
// Line-by-line comments are included for learning.
contract ReputationSystemSimple {
    mapping(address => uint256) public score;

    event Scored(address indexed user, uint256 score);

    function setScore(address user, uint256 value) external {
        // Set a reputation score.
        score[user] = value;
        emit Scored(user, value);
    }
}
