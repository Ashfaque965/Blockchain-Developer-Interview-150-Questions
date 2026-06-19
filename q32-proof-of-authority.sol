// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q32: Proof-of-Authority consensus stub.
// Line-by-line comments are included for learning.
contract ProofOfAuthority {
    // Authority whitelist.
    mapping(address => bool) public isAuthority;

    event AuthorityAdded(address indexed authority);
    event BlockProposed(address indexed authority, uint256 blockId);

    function addAuthority(address authority) external {
        // Add authority (no access control in this stub).
        // Mark authority as allowed.
        isAuthority[authority] = true;
        // Emit event for audit trail.
        emit AuthorityAdded(authority);
    }

    function proposeBlock(uint256 blockId) external {
        // Only authorities can propose blocks.
        require(isAuthority[msg.sender], "Not authority");
        // Emit proposal event.
        emit BlockProposed(msg.sender, blockId);
    }
}
