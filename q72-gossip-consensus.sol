// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q72: Gossip/rumor spreading consensus stub.
// Line-by-line comments are included for learning.
contract GossipConsensusStub {
    // Rumor id => count.
    mapping(bytes32 => uint256) public rumors;

    event RumorHeard(bytes32 indexed rumorId, address indexed from);

    function hearRumor(bytes32 rumorId) external {
        // Record that a rumor was heard.
        rumors[rumorId] += 1;
        emit RumorHeard(rumorId, msg.sender);
    }
}
