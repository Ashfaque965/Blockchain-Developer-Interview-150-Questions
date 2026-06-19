// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q145: Decentralized real-time bidding platform stub.
// Line-by-line comments are included for learning.
contract RealTimeBiddingStub {
    struct Bid {
        address bidder;
        uint256 amount;
    }

    mapping(bytes32 => Bid) public highest;

    event BidPlaced(bytes32 indexed slotId, address indexed bidder, uint256 amount);

    function bid(bytes32 slotId) external payable {
        // Place a bid on a slot.
        require(msg.value > highest[slotId].amount, "Too low");
        highest[slotId] = Bid({ bidder: msg.sender, amount: msg.value });
        emit BidPlaced(slotId, msg.sender, msg.value);
    }
}
