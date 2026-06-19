// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q138: Decentralized governance platform.
// Line-by-line comments are included for learning.
contract GovernancePlatform {
    mapping(bytes32 => uint256) public votes;

    event Voted(bytes32 indexed proposalId, address indexed voter);

    function vote(bytes32 proposalId) external {
        // Record a vote on a proposal.
        votes[proposalId] += 1;
        emit Voted(proposalId, msg.sender);
    }
}
