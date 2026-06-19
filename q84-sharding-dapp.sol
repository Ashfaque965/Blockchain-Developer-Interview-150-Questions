// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q84: Sharding-based DApp stub.
// Line-by-line comments are included for learning.
contract ShardingDappStub {
    mapping(uint256 => bytes32) public shardRoots;

    event ShardUpdated(uint256 indexed shardId, bytes32 root);

    function updateShard(uint256 shardId, bytes32 root) external {
        // Update shard state root.
        shardRoots[shardId] = root;
        emit ShardUpdated(shardId, root);
    }
}
