// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q58: Filecoin/Storj DApp stub.
// Line-by-line comments are included for learning.
contract FileStorageRegistry {
    struct FileEntry {
        string cid;
        address owner;
    }

    mapping(bytes32 => FileEntry) public files;

    event FileRegistered(bytes32 indexed id, string cid, address indexed owner);

    function register(bytes32 id, string calldata cid) external {
        // Store file reference for decentralized storage.
        require(files[id].owner == address(0), "Exists");
        files[id] = FileEntry({ cid: cid, owner: msg.sender });
        emit FileRegistered(id, cid, msg.sender);
    }
}
