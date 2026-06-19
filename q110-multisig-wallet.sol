// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q110: Multi-signature wallet.
// Line-by-line comments are included for learning.
contract MultisigWallet {
    address[] public owners;
    mapping(address => bool) public isOwner;
    uint256 public required;

    mapping(bytes32 => uint256) public approvals;

    constructor(address[] memory _owners, uint256 _required) {
        // Initialize owners and threshold.
        owners = _owners;
        required = _required;
        for (uint256 i = 0; i < _owners.length; i++) {
            isOwner[_owners[i]] = true;
        }
    }

    function approve(bytes32 txId) external {
        // Approve a transaction by id.
        require(isOwner[msg.sender], "Not owner");
        approvals[txId] += 1;
    }

    function isApproved(bytes32 txId) external view returns (bool) {
        // Check if threshold is met.
        return approvals[txId] >= required;
    }
}
