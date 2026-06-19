// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q11: Distributed file system stub.
// Store file hashes on-chain; actual file storage is off-chain.
// Line-by-line comments are included for learning.
contract FileHashRegistry {
    // File record stored on-chain for integrity checks.
    struct FileRecord {
        // Hash of the file content.
        bytes32 fileHash;
        // Off-chain URI (IPFS/HTTP/etc.).
        string uri;
        // Uploader address.
        address uploader;
        // Timestamp of registration.
        uint256 timestamp;
    }

    // Mapping of file hash to record.
    mapping(bytes32 => FileRecord) public files;

    event FileRegistered(bytes32 indexed fileHash, string uri, address indexed uploader);

    function register(bytes32 fileHash, string calldata uri) external {
        // Register a file hash and its off-chain URI.
        // Ensure it has not been registered before.
        require(files[fileHash].timestamp == 0, "Already registered");
        files[fileHash] = FileRecord({
            // Store hash.
            fileHash: fileHash,
            // Store URI.
            uri: uri,
            // Store uploader.
            uploader: msg.sender,
            // Store current block time.
            timestamp: block.timestamp
        });
        // Emit event for off-chain watchers.
        emit FileRegistered(fileHash, uri, msg.sender);
    }

    function verify(bytes32 fileHash) external view returns (bool) {
        // True if hash exists in the registry.
        return files[fileHash].timestamp != 0;
    }
}
