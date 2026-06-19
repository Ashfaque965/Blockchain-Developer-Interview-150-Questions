// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q42: Byzantine fault-tolerant consensus stub.
// Line-by-line comments are included for learning.
contract BftConsensusStub {
    // Validator list.
    address[] public validators;
    // Proposal approvals per block id.
    mapping(uint256 => uint256) public approvals;

    event Proposed(uint256 blockId, address indexed proposer);
    event Approved(uint256 blockId, address indexed validator);

    function addValidator(address validator) external {
        // Add validator to the set.
        validators.push(validator);
    }

    function propose(uint256 blockId) external {
        // Emit a new proposal (no leader election in this stub).
        emit Proposed(blockId, msg.sender);
    }

    function approve(uint256 blockId) external {
        // Record approval from a validator.
        approvals[blockId] += 1;
        emit Approved(blockId, msg.sender);
    }
}
