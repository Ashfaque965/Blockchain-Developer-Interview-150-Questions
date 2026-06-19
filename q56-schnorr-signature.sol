// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q56: Schnorr signature stub.
// Line-by-line comments are included for learning.
contract SchnorrStub {
    event Verified(bytes32 msgHash, bool ok);

    function verify(bytes32 msgHash, bytes calldata signature) external {
        // Stub: real Schnorr verification is off-chain.
        bool ok = signature.length > 0 && msgHash != bytes32(0);
        emit Verified(msgHash, ok);
    }
}
