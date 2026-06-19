// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q137: Decentralized identity system for healthcare.
// Line-by-line comments are included for learning.
contract HealthcareIdentity {
    mapping(address => bytes32) public recordHash;

    event Shared(address indexed patient, bytes32 hash);

    function share(bytes32 hash) external {
        // Store a medical record hash.
        recordHash[msg.sender] = hash;
        emit Shared(msg.sender, hash);
    }
}
