// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q4: Solidity-only stub (off-chain data extraction is not possible on-chain).
// This contract models a storage interface that an off-chain indexer would fill.
// Line-by-line comments are included for learning.
contract ChainDataStore {
    // Block record stored on-chain by an off-chain indexer.
    struct BlockInfo {
        // Block height.
        uint256 number;
        // Block hash.
        bytes32 hash;
        // Block timestamp.
        uint256 timestamp;
    }

    // Transaction record stored on-chain by an off-chain indexer.
    struct TxInfo {
        // Transaction hash.
        bytes32 hash;
        // Included block height.
        uint256 blockNumber;
        // Sender address.
        address from;
        // Recipient address.
        address to;
        // Value transferred.
        uint256 value;
        // Gas price used.
        uint256 gasPrice;
    }

    // Simple registries for blocks and transactions.
    mapping(uint256 => BlockInfo) public blocksByNumber;
    mapping(bytes32 => TxInfo) public txsByHash;

    function storeBlock(BlockInfo memory info) external {
        // In practice, only a trusted indexer would call this.
        // Store block record by number.
        blocksByNumber[info.number] = info;
    }

    function storeTx(TxInfo memory info) external {
        // Store transaction info for later verification.
        // Store tx record by hash.
        txsByHash[info.hash] = info;
    }
}
