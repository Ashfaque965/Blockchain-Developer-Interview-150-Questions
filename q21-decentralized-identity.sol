// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q21: Decentralized identity registry (DID-style) stub.
// Line-by-line comments are included for learning.
contract IdentityRegistry {
    // Basic DID record.
    struct Identity {
        // Owner of the DID.
        address owner;
        // Off-chain metadata URI.
        string metadataUri;
    }

    // DID (bytes32) => record.
    mapping(bytes32 => Identity) public identities;

    event IdentityRegistered(bytes32 indexed did, address indexed owner, string uri);
    event IdentityUpdated(bytes32 indexed did, string uri);

    function register(bytes32 did, string calldata uri) external {
        // Create a new identity record.
        // Ensure the DID is not already registered.
        require(identities[did].owner == address(0), "Already exists");
        // Store the identity data.
        identities[did] = Identity({ owner: msg.sender, metadataUri: uri });
        // Emit registration event.
        emit IdentityRegistered(did, msg.sender, uri);
    }

    function update(bytes32 did, string calldata uri) external {
        // Update metadata if caller owns the DID.
        require(identities[did].owner == msg.sender, "Not owner");
        // Update metadata URI.
        identities[did].metadataUri = uri;
        // Emit update event.
        emit IdentityUpdated(did, uri);
    }
}
