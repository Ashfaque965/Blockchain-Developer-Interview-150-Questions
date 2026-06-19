// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q47: Carbon credits tracking system.
// Line-by-line comments are included for learning.
contract CarbonCredits {
    mapping(address => uint256) public credits;

    event Issued(address indexed to, uint256 amount);
    event Retired(address indexed from, uint256 amount);

    function issue(address to, uint256 amount) external {
        // Issue new credits to an address.
        credits[to] += amount;
        emit Issued(to, amount);
    }

    function retire(uint256 amount) external {
        // Retire credits to offset emissions.
        require(credits[msg.sender] >= amount, "Insufficient");
        credits[msg.sender] -= amount;
        emit Retired(msg.sender, amount);
    }
}
