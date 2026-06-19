// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q151: Decentralized music streaming platform stub.
// Line-by-line comments are included for learning.
contract MusicStreamingStub {
    event Streamed(address indexed user, string trackId);

    function stream(string calldata trackId) external {
        // Emit event for a stream.
        emit Streamed(msg.sender, trackId);
    }
}
