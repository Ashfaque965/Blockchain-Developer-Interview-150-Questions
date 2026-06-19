// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q82: BFT consensus protocol stub.
// Line-by-line comments are included for learning.
contract BftConsensus {
    // Validator approvals per proposal.
    mapping(uint256 => uint256) public approvals;

    event Proposed(uint256 indexed proposalId, address indexed proposer);
    event Approved(uint256 indexed proposalId, address indexed validator);

    function propose(uint256 proposalId) external {
        // Emit proposal event.
        emit Proposed(proposalId, msg.sender);
    }

    function approve(uint256 proposalId) external {
        // Record a validator approval.
        approvals[proposalId] += 1;
        emit Approved(proposalId, msg.sender);
    }
}
