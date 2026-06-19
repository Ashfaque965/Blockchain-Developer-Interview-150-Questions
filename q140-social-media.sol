// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q140: Decentralized social media platform stub.
// Line-by-line comments are included for learning.
contract SocialMediaStub {
    event Post(address indexed author, string content);

    function post(string calldata content) external {
        // Publish a post.
        emit Post(msg.sender, content);
    }
}
