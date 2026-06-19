// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q144: Decentralized advertising platform stub.
// Line-by-line comments are included for learning.
contract AdvertisingPlatformStub {
    mapping(address => uint256) public rewards;

    event Rewarded(address indexed user, uint256 amount);

    function reward(address user, uint256 amount) external {
        // Reward user for ad interaction.
        rewards[user] += amount;
        emit Rewarded(user, amount);
    }
}
