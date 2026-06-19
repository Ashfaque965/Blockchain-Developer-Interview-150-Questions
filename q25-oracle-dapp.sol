// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q25: DApp oracle usage stub.
// Stores oracle data on-chain; the off-chain oracle feeds values.
// Line-by-line comments are included for learning.
contract OracleConsumer {
    // Authorized oracle address.
    address public oracle;
    // Last value reported by the oracle.
    uint256 public latestValue;

    event OracleUpdated(uint256 value);

    constructor(address oracleAddress) {
        // Set oracle address.
        oracle = oracleAddress;
    }

    function update(uint256 value) external {
        // Only oracle can update the value.
        require(msg.sender == oracle, "Only oracle");
        // Store the new oracle value.
        latestValue = value;
        // Emit update event.
        emit OracleUpdated(value);
    }
}
