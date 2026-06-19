// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q17: Bitcoin address generation stub.
// Actual Base58Check and RIPEMD-160 are not available in Solidity by default.
// Line-by-line comments are included for learning.
contract BitcoinAddressStub {
    function pubKeyHash(bytes calldata pubKey) external pure returns (bytes32) {
        // Placeholder for HASH160 = RIPEMD160(SHA256(pubKey)).
        // Keccak is used here only as a stand-in.
        // Hash the public key bytes.
        return keccak256(pubKey);
    }
}
