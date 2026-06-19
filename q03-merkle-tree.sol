// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q3: Merkle tree proof verification in Solidity.
// Line-by-line comments are included for learning.
contract MerkleTreeVerifier {
    function hashLeaf(bytes memory leaf) public pure returns (bytes32) {
        // Leaf hashing (Keccak-256).
        // Hash the raw leaf bytes.
        return keccak256(leaf);
    }

    function hashPair(bytes32 left, bytes32 right) public pure returns (bytes32) {
        // Parent hash of two children.
        // Concatenate left and right hashes.
        return keccak256(abi.encodePacked(left, right));
    }

    function verify(
        bytes memory leaf,
        bytes32[] memory proof,
        bool[] memory isLeft,
        bytes32 root
    ) external pure returns (bool) {
        // Recompute root from leaf and proof.
        // Start from leaf hash.
        bytes32 h = hashLeaf(leaf);
        // Iterate over each proof element.
        for (uint256 i = 0; i < proof.length; i++) {
            // Order matters: sibling on left or right.
            h = isLeft[i] ? hashPair(proof[i], h) : hashPair(h, proof[i]);
        }
        // Valid if computed root matches expected root.
        return h == root;
    }
}
