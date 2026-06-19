// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q49: ZK proof scheme for private data exchange stub.
// Line-by-line comments are included for learning.
interface IZkVerifier {
    function verify(bytes calldata proof, bytes32[] calldata publicSignals) external view returns (bool);
}

contract ZkDataExchange {
    IZkVerifier public verifier;

    constructor(address verifierAddress) {
        // Set verifier address.
        verifier = IZkVerifier(verifierAddress);
    }

    function verifyExchange(bytes calldata proof, bytes32[] calldata publicSignals) external view returns (bool) {
        // Verify proof for the data exchange.
        return verifier.verify(proof, publicSignals);
    }
}
