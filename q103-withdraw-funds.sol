// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q103: Withdraw funds from a contract.
// Line-by-line comments are included for learning.
contract WithdrawFunds {
    address public owner;

    constructor() {
        // Set contract owner.
        owner = msg.sender;
    }

    function withdraw(uint256 amount) external {
        // Only owner can withdraw.
        require(msg.sender == owner, "Not owner");
        // Transfer ETH to owner.
        payable(owner).transfer(amount);
    }

    receive() external payable {}
}
