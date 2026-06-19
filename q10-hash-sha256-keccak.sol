// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q10: Secure hashing using SHA-256 and Keccak-256 in Solidity.
// Line-by-line comments are included for learning.
contract HashingDemo {
    function sha256Hash(bytes memory data) external pure returns (bytes32) {
        // SHA-256 precompile.
        // Hash bytes with SHA-256.
        return sha256(data);
    }

    function keccakHash(bytes memory data) external pure returns (bytes32) {
        // Keccak-256 (native opcode).
        // Hash bytes with Keccak-256.
        return keccak256(data);
    }
}
