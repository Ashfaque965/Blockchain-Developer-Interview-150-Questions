// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q85: Real-time bidding advertising platform.
// Line-by-line comments are included for learning.
contract RealTimeBiddingAds {
    struct Bid {
        address bidder;
        uint256 amount;
    }

    mapping(bytes32 => Bid) public highestBid;

    event BidPlaced(bytes32 indexed slotId, address indexed bidder, uint256 amount);

    function bid(bytes32 slotId) external payable {
        // Place a bid for an ad slot.
        require(msg.value > highestBid[slotId].amount, "Too low");
        highestBid[slotId] = Bid({ bidder: msg.sender, amount: msg.value });
        emit BidPlaced(slotId, msg.sender, msg.value);
    }
}
