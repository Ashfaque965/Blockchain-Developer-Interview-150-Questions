// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q46: Hash-based unique identifier.
// Line-by-line comments are included for learning.
contract HashIdentifier {
    function id(bytes memory data) external pure returns (bytes32) {
        // Compute Keccak-256 hash as an identifier.
        return keccak256(data);
    }
}
