// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q113: Blind auction using commit-reveal.
// Line-by-line comments are included for learning.
contract BlindAuction {
    uint256 public biddingEnd;
    uint256 public revealEnd;
    mapping(address => bytes32) public commitments;

    constructor(uint256 biddingDuration, uint256 revealDuration) {
        // Set bidding and reveal windows.
        biddingEnd = block.timestamp + biddingDuration;
        revealEnd = biddingEnd + revealDuration;
    }

    function commit(bytes32 commitment) external {
        // Commit bid hash.
        require(block.timestamp < biddingEnd, "Ended");
        commitments[msg.sender] = commitment;
    }

    function reveal(uint256 amount, bytes32 salt) external view returns (bool) {
        // Verify reveal against commitment.
        require(block.timestamp >= biddingEnd && block.timestamp < revealEnd, "Reveal closed");
        return commitments[msg.sender] == keccak256(abi.encodePacked(amount, salt));
    }
}
