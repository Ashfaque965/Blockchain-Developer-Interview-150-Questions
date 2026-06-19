// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q136: Yield farming contract stub.
// Line-by-line comments are included for learning.
contract YieldFarmingStub {
    mapping(address => uint256) public stake;
    mapping(address => uint256) public rewards;

    function stakeTokens() external payable {
        // Stake to earn yield.
        stake[msg.sender] += msg.value;
    }

    function reward(address user, uint256 amount) external {
        // Grant farming reward.
        rewards[user] += amount;
    }
}
