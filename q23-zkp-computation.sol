// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q23: ZK proof verification stub for computation correctness.
// Line-by-line comments are included for learning.
interface IZkVerifier {
    // Verify a proof given its public signals.
    function verify(bytes calldata proof, bytes32[] calldata publicSignals) external view returns (bool);
}

contract ComputationVerifier {
    // Verifier contract for the ZK proof.
    IZkVerifier public verifier;

    constructor(address verifierAddress) {
        // Set verifier address.
        verifier = IZkVerifier(verifierAddress);
    }

    function verifyComputation(bytes calldata proof, bytes32[] calldata publicSignals) external view returns (bool) {
        // publicSignals could include input/output hashes for the computation.
        // Return verification result from verifier.
        return verifier.verify(proof, publicSignals);
    }
}
