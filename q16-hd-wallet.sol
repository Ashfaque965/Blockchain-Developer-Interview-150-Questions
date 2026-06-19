// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q16: HD wallet stub (BIP-39/BIP-44 are off-chain standards).
// Solidity cannot derive BIP-39 mnemonics securely or handle full BIP-32 paths.
// Line-by-line comments are included for learning.
contract HdWalletStub {
    function deriveSeed(bytes32 entropy) external pure returns (bytes32) {
        // Placeholder for mnemonic->seed derivation.
        // Hash entropy as a stand-in for seed.
        return keccak256(abi.encodePacked(entropy));
    }

    function deriveChild(bytes32 parent, uint256 index) external pure returns (bytes32) {
        // Placeholder for BIP-32 child derivation.
        // Hash parent and index as a stand-in for child key.
        return keccak256(abi.encodePacked(parent, index));
    }
}
