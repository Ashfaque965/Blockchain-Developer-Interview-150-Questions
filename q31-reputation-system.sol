// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q31: Decentralized reputation system.
// Line-by-line comments are included for learning.
contract ReputationSystem {
    // Reputation score per user (can be negative).
    mapping(address => int256) public reputation;

    event ReputationUpdated(address indexed user, int256 newScore, int256 delta);

    function updateReputation(address user, int256 delta) external {
        // Adjust reputation by delta.
        // Add delta to current score.
        reputation[user] += delta;
        // Emit update event.
        emit ReputationUpdated(user, reputation[user], delta);
    }
}
