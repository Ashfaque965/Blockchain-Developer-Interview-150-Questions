// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q34: Off-chain scaling DApp stub (Plasma/Raiden style).
// This contract acts as an on-chain settlement layer.
// Line-by-line comments are included for learning.
contract OffchainSettlement {
    // Operator coordinates off-chain state.
    address public operator;

    event Deposit(address indexed user, uint256 amount);
    event Exit(address indexed user, uint256 amount, bytes32 stateHash);

    constructor() {
        // Set operator to deployer.
        operator = msg.sender;
    }

    function deposit() external payable {
        // User deposits funds into the settlement layer.
        // Emit deposit event for off-chain accounting.
        emit Deposit(msg.sender, msg.value);
    }

    function exit(bytes32 stateHash, uint256 amount) external {
        // In practice, stateHash is signed by operator and participants.
        // Emit exit event.
        emit Exit(msg.sender, amount, stateHash);
        // Transfer funds to the exiting user.
        payable(msg.sender).transfer(amount);
    }
}
