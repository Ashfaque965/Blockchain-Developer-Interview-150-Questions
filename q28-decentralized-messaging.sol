// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q28: Decentralized messaging stub.
// Messages are encrypted off-chain; only ciphertext is stored on-chain.
// Line-by-line comments are included for learning.
contract Messaging {
    // Encrypted message structure.
    struct Message {
        address from;
        address to;
        string ciphertext;
        uint256 timestamp;
    }

    // User inbox (array of messages).
    mapping(address => Message[]) public inbox;

    event MessageSent(address indexed from, address indexed to);

    function send(address to, string calldata ciphertext) external {
        // Store ciphertext for the recipient.
        inbox[to].push(Message({
            // Sender address.
            from: msg.sender,
            // Recipient address.
            to: to,
            // Encrypted message payload.
            ciphertext: ciphertext,
            // Timestamp recorded at send time.
            timestamp: block.timestamp
        }));
        // Emit event for off-chain notifications.
        emit MessageSent(msg.sender, to);
    }

    function inboxCount(address user) external view returns (uint256) {
        // Number of messages for a user.
        return inbox[user].length;
    }
}
