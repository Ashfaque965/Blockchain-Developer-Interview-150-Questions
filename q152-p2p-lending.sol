// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q152: Decentralized peer-to-peer lending platform stub.
// Line-by-line comments are included for learning.
contract P2PLendingStub {
    mapping(address => uint256) public loan;

    event Borrowed(address indexed user, uint256 amount);

    function borrow(uint256 amount) external {
        // Record a loan (funding off-chain in stub).
        loan[msg.sender] += amount;
        emit Borrowed(msg.sender, amount);
    }
}
