// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q54: Sidechain DApp with unique governance stub.
// Line-by-line comments are included for learning.
contract SidechainGovernance {
    address public operator;
    mapping(address => uint256) public votes;

    event ProposalSubmitted(bytes32 indexed proposalId);
    event Voted(address indexed voter, bytes32 indexed proposalId, uint256 weight);

    constructor() {
        // Set operator to deployer.
        operator = msg.sender;
    }

    function submitProposal(bytes32 proposalId) external {
        // Emit a proposal event (off-chain governance).
        emit ProposalSubmitted(proposalId);
    }

    function vote(bytes32 proposalId, uint256 weight) external {
        // Record a vote weight per address.
        votes[msg.sender] += weight;
        emit Voted(msg.sender, proposalId, weight);
    }
}
