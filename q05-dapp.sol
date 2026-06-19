// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q5: Solidity-only stub for a DApp interaction target.
// The DApp UI is off-chain; this is the on-chain contract it calls.
// Line-by-line comments are included for learning.
contract SimpleTokenTarget {
    // Token name (displayed by the DApp UI).
    // User-facing name.
    string public name = "SimpleTokenTarget";
    // Minimal balance mapping (no allowances in this stub).
    // Account balances.
    mapping(address => uint256) public balanceOf;

    event Transfer(address indexed from, address indexed to, uint256 value);

    constructor(uint256 initialSupply) {
        // Mint initial supply to the deployer.
        // Assign full supply to deployer balance.
        balanceOf[msg.sender] = initialSupply;
    }

    function transfer(address to, uint256 value) external returns (bool) {
        // Basic transfer with balance checks.
        // Verify sufficient balance.
        require(balanceOf[msg.sender] >= value, "Balance too low");
        // Deduct from sender.
        balanceOf[msg.sender] -= value;
        // Credit recipient.
        balanceOf[to] += value;
        // Emit transfer event.
        emit Transfer(msg.sender, to, value);
        // Return success flag.
        return true;
    }
}
