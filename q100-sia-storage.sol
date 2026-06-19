// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q100: Decentralized storage using Sia stub.
// Line-by-line comments are included for learning.
contract SiaStorageStub {
    mapping(bytes32 => string) public skylinks;

    event Stored(bytes32 indexed id, string skylink);

    function store(bytes32 id, string calldata skylink) external {
        // Store a Sia skylink reference.
        skylinks[id] = skylink;
        emit Stored(id, skylink);
    }
}
