// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q89: Reputation system for freelancers.
// Line-by-line comments are included for learning.
contract FreelancerReputation {
    mapping(address => uint256) public score;

    event Rated(address indexed freelancer, uint256 score);

    function rate(address freelancer, uint256 value) external {
        // Record freelancer reputation score.
        score[freelancer] = value;
        emit Rated(freelancer, value);
    }
}
