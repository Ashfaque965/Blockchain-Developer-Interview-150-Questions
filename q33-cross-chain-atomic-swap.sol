// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q33: Cross-chain atomic swap stub (HTLC on one chain).
// Line-by-line comments are included for learning.
contract AtomicSwapHTLC {
    // Participants and hash lock.
    address public sender;
    address public receiver;
    bytes32 public hashLock;
    // Refund timelock.
    uint256 public timelock;

    constructor(address _receiver, bytes32 _hashLock, uint256 _timelock) payable {
        // Fund the HTLC at deployment.
        // Store sender.
        sender = msg.sender;
        // Store receiver.
        receiver = _receiver;
        // Store hash lock.
        hashLock = _hashLock;
        // Set timelock expiry.
        timelock = block.timestamp + _timelock;
    }

    function claim(bytes32 preimage) external {
        // Receiver claims by revealing preimage.
        require(msg.sender == receiver, "Only receiver");
        // Validate preimage matches hash lock.
        require(keccak256(abi.encodePacked(preimage)) == hashLock, "Bad preimage");
        // Transfer full balance to receiver.
        payable(receiver).transfer(address(this).balance);
    }

    function refund() external {
        // Sender refunds after timelock expiry.
        require(block.timestamp >= timelock, "Not expired");
        require(msg.sender == sender, "Only sender");
        // Refund remaining balance to sender.
        payable(sender).transfer(address(this).balance);
    }
}
