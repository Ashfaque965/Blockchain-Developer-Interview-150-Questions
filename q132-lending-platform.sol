// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q132: Lending platform stub.
// Line-by-line comments are included for learning.
contract LendingPlatformStub {
    mapping(address => uint256) public deposits;
    mapping(address => uint256) public borrows;

    function deposit() external payable {
        // Deposit funds for lending.
        deposits[msg.sender] += msg.value;
    }

    function borrow(uint256 amount) external {
        // Borrow funds (no collateral check in stub).
        borrows[msg.sender] += amount;
        payable(msg.sender).transfer(amount);
    }
}
