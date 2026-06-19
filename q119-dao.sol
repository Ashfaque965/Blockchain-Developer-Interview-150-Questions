// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q119: DAO with governance voting.
// Line-by-line comments are included for learning.
contract DaoGovernance {
    struct Proposal {
        string description;
        uint256 votesFor;
        uint256 votesAgainst;
    }

    mapping(uint256 => Proposal) public proposals;

    event Proposed(uint256 indexed id, string description);

    function propose(uint256 id, string calldata description) external {
        // Create a proposal.
        proposals[id] = Proposal({ description: description, votesFor: 0, votesAgainst: 0 });
        emit Proposed(id, description);
    }
}
