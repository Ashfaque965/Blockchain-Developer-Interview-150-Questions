// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q74: ZK-SNARKs DApp stub.
// Line-by-line comments are included for learning.
interface IZkVerifier {
    function verify(bytes calldata proof, bytes32[] calldata publicSignals) external view returns (bool);
}

contract ZkSnarksDapp {
    IZkVerifier public verifier;

    constructor(address verifierAddress) {
        // Set verifier.
        verifier = IZkVerifier(verifierAddress);
    }

    function submit(bytes calldata proof, bytes32[] calldata publicSignals) external view returns (bool) {
        // Verify proof.
        return verifier.verify(proof, publicSignals);
    }
}
