// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q19: DApp using IPFS stub.
// The on-chain part stores IPFS CIDs; UI/interaction is off-chain.
// Line-by-line comments are included for learning.
contract IpfsCidRegistry {
    // Basic file reference stored by CID.
    struct FileRef {
        string cid;
        address owner;
        uint256 timestamp;
    }

    // id => file reference.
    mapping(bytes32 => FileRef) public files;

    event FileAdded(bytes32 indexed id, string cid, address indexed owner);

    function addFile(bytes32 id, string calldata cid) external {
        // Save CID and record ownership.
        require(files[id].timestamp == 0, "Exists");
        // Store metadata.
        files[id] = FileRef({ cid: cid, owner: msg.sender, timestamp: block.timestamp });
        // Emit event for off-chain watchers.
        emit FileAdded(id, cid, msg.sender);
    }
}
