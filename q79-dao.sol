// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q79: Decentralized autonomous organization (DAO) stub.
// Line-by-line comments are included for learning.
contract SimpleDao {
    struct Proposal {
        string description;
        uint256 votesFor;
        uint256 votesAgainst;
        bool executed;
    }

    mapping(uint256 => Proposal) public proposals;
    mapping(uint256 => mapping(address => bool)) public hasVoted;

    event Proposed(uint256 indexed id, string description);
    event Voted(uint256 indexed id, address indexed voter, bool support);

    function propose(uint256 id, string calldata description) external {
        // Create a proposal.
        proposals[id] = Proposal({ description: description, votesFor: 0, votesAgainst: 0, executed: false });
        emit Proposed(id, description);
    }

    function vote(uint256 id, bool support) external {
        // Vote once per address.
        require(!hasVoted[id][msg.sender], "Voted");
        hasVoted[id][msg.sender] = true;
        if (support) proposals[id].votesFor += 1;
        else proposals[id].votesAgainst += 1;
        emit Voted(id, msg.sender, support);
    }
}
