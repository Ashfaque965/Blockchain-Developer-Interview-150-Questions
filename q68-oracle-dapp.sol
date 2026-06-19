// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q68: DApp using a decentralized oracle stub.
// Line-by-line comments are included for learning.
contract OracleFeed {
    address public oracle;
    uint256 public value;

    event Updated(uint256 value);

    constructor(address oracleAddress) {
        // Set oracle address.
        oracle = oracleAddress;
    }

    function update(uint256 newValue) external {
        // Only oracle can update.
        require(msg.sender == oracle, "Only oracle");
        value = newValue;
        emit Updated(newValue);
    }
}
