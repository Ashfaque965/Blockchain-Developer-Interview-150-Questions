// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q38: Identity verification using ZK proof stub.
// Line-by-line comments are included for learning.
interface IZkVerifier {
    // Verify proof against public signals.
    function verify(bytes calldata proof, bytes32[] calldata publicSignals) external view returns (bool);
}

contract ZkIdentityVerifier {
    // External verifier for identity proofs.
    IZkVerifier public verifier;

    constructor(address verifierAddress) {
        // Set verifier address.
        verifier = IZkVerifier(verifierAddress);
    }

    function verifyIdentity(bytes calldata proof, bytes32[] calldata publicSignals) external view returns (bool) {
        // Return true if the proof is valid.
        // Delegate verification to the verifier contract.
        return verifier.verify(proof, publicSignals);
    }
}
