// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q67: Healthcare platform for patient data.
// Line-by-line comments are included for learning.
contract HealthcareRecords {
    // Patient => record hash.
    mapping(address => bytes32) public records;

    event RecordUpdated(address indexed patient, bytes32 recordHash);

    function updateRecord(bytes32 recordHash) external {
        // Store a hash of patient data.
        records[msg.sender] = recordHash;
        emit RecordUpdated(msg.sender, recordHash);
    }
}
