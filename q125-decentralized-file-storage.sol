// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q125: Decentralized file storage system stub.
// Line-by-line comments are included for learning.
contract FileStorageStub {
    mapping(bytes32 => string) public files;

    event Stored(bytes32 indexed id, string uri);

    function store(bytes32 id, string calldata uri) external {
        // Store file URI or CID.
        files[id] = uri;
        emit Stored(id, uri);
    }
}
