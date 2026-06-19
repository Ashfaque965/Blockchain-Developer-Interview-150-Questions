// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q127: Tokenized real estate contract stub.
// Line-by-line comments are included for learning.
contract TokenizedRealEstate {
    uint256 public totalShares;
    mapping(address => uint256) public shares;

    event SharesIssued(address indexed investor, uint256 amount);

    constructor(uint256 _totalShares) {
        // Set total shares.
        totalShares = _totalShares;
    }

    function issue(address investor, uint256 amount) external {
        // Issue shares to an investor.
        shares[investor] += amount;
        emit SharesIssued(investor, amount);
    }
}
