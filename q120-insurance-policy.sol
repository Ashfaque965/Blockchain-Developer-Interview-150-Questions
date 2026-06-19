// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q120: Smart contract insurance policy.
// Line-by-line comments are included for learning.
contract InsurancePolicy {
    address public insured;
    uint256 public coverage;
    bool public active;

    constructor(uint256 _coverage) {
        // Set insured party and coverage.
        insured = msg.sender;
        coverage = _coverage;
        active = true;
    }

    function claim() external {
        // Pay out coverage once.
        require(msg.sender == insured, "Not insured");
        require(active, "Inactive");
        active = false;
        payable(insured).transfer(coverage);
    }

    receive() external payable {}
}
