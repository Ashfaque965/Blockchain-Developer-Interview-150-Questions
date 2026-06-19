// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q2: Solidity-only stub for block header validation.
// NOTE: Solidity cannot access historical PoW headers; this shows how you'd
// validate a provided header struct and a PoW target inside a contract.
// Line-by-line comments are included for learning.
contract HeaderVerifier {
    // Bitcoin-like block header fields.
    struct Header {
        // Block version.
        uint32 version;
        // Previous block hash.
        bytes32 prevHash;
        // Merkle root of transactions.
        bytes32 merkleRoot;
        // Timestamp.
        uint32 time;
        // Difficulty bits (compact).
        uint32 bits;
        // Nonce for PoW.
        uint32 nonce;
    }

    function serialize(Header memory h) public pure returns (bytes memory) {
        // Serialize into 80 bytes like Bitcoin block headers.
        return abi.encodePacked(
            // Version field.
            h.version,
            // Previous block hash.
            h.prevHash,
            // Merkle root.
            h.merkleRoot,
            // Timestamp.
            h.time,
            // Difficulty bits.
            h.bits,
            // Nonce.
            h.nonce
        );
    }

    function doubleSha256(bytes memory data) public pure returns (bytes32) {
        // Solidity has keccak256 only; SHA-256 exists as a precompile.
        // First SHA-256 then SHA-256 again.
        return sha256(abi.encodePacked(sha256(data)));
    }

    function bitsToTarget(uint32 bits) public pure returns (uint256) {
        // Compact bits to target (simplified).
        // Exponent is the top byte.
        uint32 exponent = bits >> 24;
        // Mantissa is the low 23 bits.
        uint32 mantissa = bits & 0x007fffff;
        // If exponent is small, shift right.
        if (exponent <= 3) {
            return uint256(mantissa) >> (8 * (3 - exponent));
        }
        // Otherwise shift left.
        return uint256(mantissa) << (8 * (exponent - 3));
    }

    function isValid(Header memory h) external pure returns (bool) {
        // Compute PoW hash and compare to target.
        // Serialize header to bytes.
        bytes32 hash = doubleSha256(serialize(h));
        // Convert bits to target threshold.
        uint256 target = bitsToTarget(h.bits);
        // Hash is treated as a big-endian integer for comparison.
        return uint256(hash) <= target;
    }
}
