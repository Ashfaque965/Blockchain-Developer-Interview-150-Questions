// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q117: Prediction market.
// Line-by-line comments are included for learning.
contract SimplePredictionMarket {
    uint256 public deadline;
    mapping(address => uint256) public betsYes;
    mapping(address => uint256) public betsNo;

    constructor(uint256 duration) {
        // Set deadline.
        deadline = block.timestamp + duration;
    }

    function betYes() external payable {
        // Place YES bet.
        require(block.timestamp < deadline, "Closed");
        betsYes[msg.sender] += msg.value;
    }

    function betNo() external payable {
        // Place NO bet.
        require(block.timestamp < deadline, "Closed");
        betsNo[msg.sender] += msg.value;
    }
}
