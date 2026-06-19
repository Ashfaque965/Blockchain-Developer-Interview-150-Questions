// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q106: Voting system where each address can vote once.
// Line-by-line comments are included for learning.
contract VoteOnce {
    mapping(address => bool) public hasVoted;
    mapping(uint256 => uint256) public votes;

    event Voted(address indexed voter, uint256 indexed option);

    function vote(uint256 option) external {
        // Prevent double voting.
        require(!hasVoted[msg.sender], "Already voted");
        hasVoted[msg.sender] = true;
        votes[option] += 1;
        emit Voted(msg.sender, option);
    }
}
