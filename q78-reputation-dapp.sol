// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q78: DApp using decentralized reputation system.
// Line-by-line comments are included for learning.
contract ReputationDapp {
    mapping(address => uint256) public score;

    event Rated(address indexed user, uint256 score);

    function rate(address user, uint256 value) external {
        // Set a simple reputation score.
        score[user] = value;
        emit Rated(user, value);
    }
}
