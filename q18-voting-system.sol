// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q18: Blockchain-based voting system.
// Line-by-line comments are included for learning.
contract VotingSystem {
    // Admin manages eligibility.
    address public admin;
    // Eligibility and vote tracking.
    mapping(address => bool) public eligible;
    mapping(address => bool) public hasVoted;
    // Candidate id => votes.
    mapping(uint256 => uint256) public votes;

    event Voted(address indexed voter, uint256 indexed candidateId);

    constructor() {
        // Set deployer as admin.
        admin = msg.sender;
    }

    function setEligible(address voter, bool value) external {
        // Admin can whitelist voters.
        require(msg.sender == admin, "Only admin");
        // Update eligibility.
        eligible[voter] = value;
    }

    function vote(uint256 candidateId) external {
        // Allow one vote per eligible address.
        require(eligible[msg.sender], "Not eligible");
        require(!hasVoted[msg.sender], "Already voted");
        // Mark voter as having voted.
        hasVoted[msg.sender] = true;
        // Increment candidate tally.
        votes[candidateId] += 1;
        // Emit vote event.
        emit Voted(msg.sender, candidateId);
    }
}
