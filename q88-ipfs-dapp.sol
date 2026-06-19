// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q88: IPFS storage DApp stub.
// Line-by-line comments are included for learning.
contract IpfsStorageDapp {
    mapping(bytes32 => string) public cids;

    event Stored(bytes32 indexed id, string cid);

    function store(bytes32 id, string calldata cid) external {
        // Store CID for decentralized storage.
        cids[id] = cid;
        emit Stored(id, cid);
    }
}
