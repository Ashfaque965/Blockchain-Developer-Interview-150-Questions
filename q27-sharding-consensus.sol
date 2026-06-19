// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q27: Sharding-based consensus stub.
// Line-by-line comments are included for learning.
contract ShardedConsensus {
    // Shard descriptor with its last block index.
    struct Shard {
        uint256 id;
        uint256 lastBlock;
    }

    // Shard id => shard state.
    mapping(uint256 => Shard) public shards;
    // Count of shards created.
    uint256 public shardCount;

    event ShardBlock(uint256 indexed shardId, uint256 blockId);

    function addShard(uint256 shardId) external {
        // Register a shard by id.
        require(shards[shardId].id == 0, "Exists");
        // Create shard record.
        shards[shardId] = Shard({ id: shardId, lastBlock: 0 });
        // Increment shard count.
        shardCount += 1;
    }

    function proposeShardBlock(uint256 shardId) external {
        // Increment shard block height.
        require(shards[shardId].id != 0, "Missing shard");
        // Increase last block number.
        shards[shardId].lastBlock += 1;
        // Emit shard block event.
        emit ShardBlock(shardId, shards[shardId].lastBlock);
    }
}
