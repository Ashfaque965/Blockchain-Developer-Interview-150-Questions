// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q8: Solidity-only stub for a custom blockchain.
// On-chain cannot host its own network; this models block storage.
// Line-by-line comments are included for learning.
contract CustomChainStorage {
    // Simple block structure for demo chain.
    struct BlockData {
        // Block index in the chain.
        uint256 index;
        // Previous block hash.
        bytes32 prevHash;
        // Current block hash.
        bytes32 hash;
        // Payload bytes.
        bytes data;
    }

    // In-memory chain array.
    BlockData[] public chain;

    constructor() {
        // Initialize genesis block.
        chain.push(BlockData({
            // Genesis index.
            index: 0,
            // No previous hash.
            prevHash: bytes32(0),
            // Hash of genesis payload.
            hash: keccak256("genesis"),
            // Genesis payload.
            data: "genesis"
        }));
    }

    function addBlock(bytes calldata data) external {
        // Link new block to previous hash.
        // Load previous block.
        BlockData storage prev = chain[chain.length - 1];
        // Compute new hash from previous hash and data.
        bytes32 hash = keccak256(abi.encodePacked(prev.hash, data));
        chain.push(BlockData({
            // Next index.
            index: prev.index + 1,
            // Store previous hash.
            prevHash: prev.hash,
            // Store new hash.
            hash: hash,
            // Store payload.
            data: data
        }));
    }

    function length() external view returns (uint256) {
        // Return current chain length.
        return chain.length;
    }
}
