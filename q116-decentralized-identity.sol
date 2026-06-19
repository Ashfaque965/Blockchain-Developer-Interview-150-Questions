// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q116: Decentralized identity system.
// Line-by-line comments are included for learning.
contract DecentralizedIdentity {
    mapping(address => bytes32) public did;

    event Registered(address indexed user, bytes32 did);

    function register(bytes32 didHash) external {
        // Register a DID hash.
        did[msg.sender] = didHash;
        emit Registered(msg.sender, didHash);
    }
}
