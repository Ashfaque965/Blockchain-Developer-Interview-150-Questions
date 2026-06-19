// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q26: Multi-sig Bitcoin transaction stub.
// Actual Bitcoin tx creation is off-chain; this models approval collection.
// Line-by-line comments are included for learning.
contract MultisigApproval {
    // Owners who can approve a tx.
    address[] public owners;
    // Owner lookup.
    mapping(address => bool) public isOwner;
    // Number of approvals required.
    uint256 public required;

    // txId => approval count.
    mapping(bytes32 => uint256) public approvals;

    constructor(address[] memory _owners, uint256 _required) {
        // Initialize owners and threshold.
        require(_owners.length >= _required && _required > 0, "Invalid setup");
        // Store owners list.
        owners = _owners;
        // Store threshold.
        required = _required;
        // Mark each owner as approved signer.
        for (uint256 i = 0; i < _owners.length; i++) {
            isOwner[_owners[i]] = true;
        }
    }

    function approve(bytes32 txId) external {
        // Record an approval for the txId.
        require(isOwner[msg.sender], "Not owner");
        // Increment approval count.
        approvals[txId] += 1;
    }

    function isApproved(bytes32 txId) external view returns (bool) {
        // True if approvals meet threshold.
        return approvals[txId] >= required;
    }
}
