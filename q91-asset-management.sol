// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q91: Multi-collateral asset management platform.
// Line-by-line comments are included for learning.
contract AssetManagement {
    mapping(address => mapping(address => uint256)) public collateral;

    event Deposited(address indexed user, address indexed token, uint256 amount);

    function deposit(address token, uint256 amount) external {
        // Record collateral deposit (token transfer off-chain in this stub).
        collateral[msg.sender][token] += amount;
        emit Deposited(msg.sender, token, amount);
    }
}
