// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q111: Staking system with rewards.
// Line-by-line comments are included for learning.
contract StakingRewards {
    mapping(address => uint256) public stake;
    mapping(address => uint256) public rewards;

    event Staked(address indexed user, uint256 amount);
    event Rewarded(address indexed user, uint256 amount);

    function stakeTokens() external payable {
        // Stake ETH as placeholder.
        stake[msg.sender] += msg.value;
        emit Staked(msg.sender, msg.value);
    }

    function distributeReward(address user, uint256 amount) external {
        // Grant reward to a staker.
        rewards[user] += amount;
        emit Rewarded(user, amount);
    }
}
