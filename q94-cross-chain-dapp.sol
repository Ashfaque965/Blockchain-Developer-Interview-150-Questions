// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q94: Cross-chain interoperability DApp stub.
// Line-by-line comments are included for learning.
contract CrossChainDappStub {
    event MessageSent(bytes32 indexed destChain, bytes payload);

    function send(bytes32 destChain, bytes calldata payload) external {
        // Emit cross-chain message event.
        emit MessageSent(destChain, payload);
    }
}
