// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q98: Decentralized oracle system stub.
// Line-by-line comments are included for learning.
contract OracleSystemStub {
    mapping(bytes32 => uint256) public values;

    event Updated(bytes32 indexed key, uint256 value);

    function update(bytes32 key, uint256 value) external {
        // Update oracle value for a key.
        values[key] = value;
        emit Updated(key, value);
    }
}
