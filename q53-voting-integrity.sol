// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q53: Voting system with integrity and transparency.
// Line-by-line comments are included for learning.
contract TransparentVoting {
    address public admin;
    mapping(address => bool) public eligible;
    mapping(address => bool) public hasVoted;
    mapping(uint256 => uint256) public votes;

    event Voted(address indexed voter, uint256 indexed candidateId);

    constructor() {
        // Set deployer as admin.
        admin = msg.sender;
    }

    function setEligible(address voter, bool value) external {
        // Admin whitelists voters.
        require(msg.sender == admin, "Only admin");
        eligible[voter] = value;
    }

    function vote(uint256 candidateId) external {
        // One vote per eligible user.
        require(eligible[msg.sender], "Not eligible");
        require(!hasVoted[msg.sender], "Already voted");
        hasVoted[msg.sender] = true;
        votes[candidateId] += 1;
        emit Voted(msg.sender, candidateId);
    }
}
