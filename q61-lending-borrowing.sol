// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q61: Decentralized lending and borrowing platform.
// Line-by-line comments are included for learning.
contract LendingBorrowing {
    // Collateral balance per user.
    mapping(address => uint256) public collateral;
    // Debt balance per user.
    mapping(address => uint256) public debt;
    // Simple fixed interest rate in basis points.
    uint256 public interestBps = 200;

    event Deposited(address indexed user, uint256 amount);
    event Borrowed(address indexed user, uint256 amount);
    event Repaid(address indexed user, uint256 amount);

    function depositCollateral() external payable {
        // User deposits ETH as collateral.
        collateral[msg.sender] += msg.value;
        emit Deposited(msg.sender, msg.value);
    }

    function borrow(uint256 amount) external {
        // Borrow up to 50% of collateral.
        require(collateral[msg.sender] / 2 >= debt[msg.sender] + amount, "Too much");
        debt[msg.sender] += amount;
        payable(msg.sender).transfer(amount);
        emit Borrowed(msg.sender, amount);
    }

    function repay() external payable {
        // Repay outstanding debt.
        uint256 owed = debt[msg.sender];
        require(owed > 0, "No debt");
        uint256 interest = (owed * interestBps) / 10000;
        uint256 total = owed + interest;
        require(msg.value >= total, "Insufficient");
        debt[msg.sender] = 0;
        emit Repaid(msg.sender, total);
    }
}
