// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q15: Sealed-bid auction using commit-reveal.
// Line-by-line comments are included for learning.
contract SealedBidAuction {
    // Seller of the item.
    address public seller;
    // Commit and reveal deadlines.
    uint256 public biddingEnd;
    uint256 public revealEnd;

    mapping(address => bytes32) public commitments;
    mapping(address => uint256) public revealedBids;

    address public highestBidder;
    uint256 public highestBid;

    event BidCommitted(address indexed bidder);
    event BidRevealed(address indexed bidder, uint256 amount);

    constructor(uint256 biddingDuration, uint256 revealDuration) {
        // Set phase windows.
        seller = msg.sender;
        biddingEnd = block.timestamp + biddingDuration;
        revealEnd = biddingEnd + revealDuration;
    }

    function commitBid(bytes32 commitment) external {
        // Commit hash of (amount, salt).
        require(block.timestamp < biddingEnd, "Bidding over");
        // Store commitment for bidder.
        commitments[msg.sender] = commitment;
        // Emit commit event.
        emit BidCommitted(msg.sender);
    }

    function revealBid(uint256 amount, bytes32 salt) external {
        // Reveal amount and salt to match commitment.
        require(block.timestamp >= biddingEnd && block.timestamp < revealEnd, "Reveal phase closed");
        // Compute expected commitment.
        bytes32 expected = keccak256(abi.encodePacked(amount, salt));
        require(commitments[msg.sender] == expected, "Invalid reveal");
        // Store revealed amount.
        revealedBids[msg.sender] = amount;
        // Track highest bid.
        if (amount > highestBid) {
            highestBid = amount;
            highestBidder = msg.sender;
        }
        // Emit reveal event.
        emit BidRevealed(msg.sender, amount);
    }
}
