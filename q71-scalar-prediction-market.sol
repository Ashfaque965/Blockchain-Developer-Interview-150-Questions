// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q71: Prediction market with scalar voting.
// Line-by-line comments are included for learning.
contract ScalarPredictionMarket {
    address public oracle;
    uint256 public deadline;
    uint256 public totalWeight;
    uint256 public weightedSum;

    mapping(address => bool) public voted;

    constructor(address _oracle, uint256 duration) {
        // Initialize market.
        oracle = _oracle;
        deadline = block.timestamp + duration;
    }

    function vote(uint256 value, uint256 weight) external {
        // Vote on a scalar outcome (0..100).
        require(block.timestamp < deadline, "Closed");
        require(!voted[msg.sender], "Voted");
        require(value <= 100, "Out of range");
        voted[msg.sender] = true;
        totalWeight += weight;
        weightedSum += value * weight;
    }

    function result() external view returns (uint256) {
        // Return weighted average.
        require(totalWeight > 0, "No votes");
        return weightedSum / totalWeight;
    }
}
