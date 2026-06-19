// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q48: IPFS/IPLD DApp stub.
// Line-by-line comments are included for learning.
contract IpfsIpldRegistry {
    struct Entry {
        string cid;
        string ipldPath;
        address owner;
    }

    mapping(bytes32 => Entry) public entries;

    event EntryAdded(bytes32 indexed id, string cid, string ipldPath, address indexed owner);

    function addEntry(bytes32 id, string calldata cid, string calldata ipldPath) external {
        // Store a CID and IPLD path.
        require(entries[id].owner == address(0), "Exists");
        entries[id] = Entry({ cid: cid, ipldPath: ipldPath, owner: msg.sender });
        emit EntryAdded(id, cid, ipldPath, msg.sender);
    }
}
