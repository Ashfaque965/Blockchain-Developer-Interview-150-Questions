// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q63: Reputation system with token incentives.
// Line-by-line comments are included for learning.
contract ReputationIncentives {
    // Reputation points per user.
    mapping(address => int256) public reputation;
    // Reward token balance per user (simple points).
    mapping(address => uint256) public rewards;

    event Rewarded(address indexed user, uint256 amount);
    event Penalized(address indexed user, int256 delta);

    function reward(address user, uint256 amount) external {
        // Increase reputation and rewards.
        reputation[user] += int256(amount);
        rewards[user] += amount;
        emit Rewarded(user, amount);
    }

    function penalize(address user, uint256 amount) external {
        // Decrease reputation for bad behavior.
        reputation[user] -= int256(amount);
        emit Penalized(user, -int256(amount));
    }
}
