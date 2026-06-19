// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q30: Blockchain event monitor stub.
// Monitoring and triggering actions is off-chain; this emits events for listeners.
// Line-by-line comments are included for learning.
contract EventSource {
    // Event that off-chain systems listen for.
    event Trigger(bytes32 indexed topic, uint256 value);

    function emitTrigger(bytes32 topic, uint256 value) external {
        // Emit an event that off-chain listeners can monitor.
        // Emit the specified topic/value pair.
        emit Trigger(topic, value);
    }
}
