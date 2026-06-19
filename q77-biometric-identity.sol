// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q77: Biometric identity verification system.
// Line-by-line comments are included for learning.
contract BiometricIdentity {
    address public admin;
    mapping(address => bytes32) public biometricHash;

    event Registered(address indexed user, bytes32 hash);

    constructor() {
        // Set admin.
        admin = msg.sender;
    }

    function register(bytes32 hash) external {
        // Store biometric hash.
        biometricHash[msg.sender] = hash;
        emit Registered(msg.sender, hash);
    }

    function verify(address user, bytes32 hash) external view returns (bool) {
        // Verify hash equality.
        return biometricHash[user] == hash;
    }
}
