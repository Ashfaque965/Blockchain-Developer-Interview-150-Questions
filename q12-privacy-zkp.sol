// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q12: Privacy-focused blockchain stub using zero-knowledge proofs.
// This contract models a verifier interface for ZK proofs.
// Line-by-line comments are included for learning.
interface IZkVerifier {
    // Verify proof against public signals.
    function verify(bytes calldata proof, bytes32[] calldata publicSignals) external view returns (bool);
}

contract PrivateLedger {
    // External verifier for ZK proofs.
    IZkVerifier public verifier;

    event CommitmentSubmitted(bytes32 commitment, address indexed sender);

    constructor(address verifierAddress) {
        // Set verifier contract.
        verifier = IZkVerifier(verifierAddress);
    }

    function submitCommitment(bytes32 commitment, bytes calldata proof, bytes32[] calldata publicSignals) external {
        // In a real system, publicSignals bind proof to commitment and sender.
        // Validate proof before accepting commitment.
        require(verifier.verify(proof, publicSignals), "Invalid proof");
        // Emit commitment for off-chain tracking.
        emit CommitmentSubmitted(commitment, msg.sender);
    }
}
