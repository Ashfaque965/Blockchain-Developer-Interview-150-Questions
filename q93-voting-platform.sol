// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q93: Voting platform with integrity.
// Line-by-line comments are included for learning.
contract VotingPlatform {
    mapping(address => bool) public hasVoted;
    mapping(uint256 => uint256) public votes;

    event Voted(address indexed voter, uint256 candidateId);

    function vote(uint256 candidateId) external {
        // One vote per address.
        require(!hasVoted[msg.sender], "Already voted");
        hasVoted[msg.sender] = true;
        votes[candidateId] += 1;
        emit Voted(msg.sender, candidateId);
    }
}
