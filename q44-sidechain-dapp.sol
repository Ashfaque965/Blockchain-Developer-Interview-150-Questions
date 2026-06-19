// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q44: Sidechain DApp stub for scalability.
// Line-by-line comments are included for learning.
contract SidechainSettlement {
    // Operator that posts sidechain state to mainnet.
    address public operator;

    event StateCommitted(bytes32 stateRoot);

    constructor() {
        // Set operator to deployer.
        operator = msg.sender;
    }

    function commitState(bytes32 stateRoot) external {
        // Only operator can commit state.
        require(msg.sender == operator, "Only operator");
        emit StateCommitted(stateRoot);
    }
}
