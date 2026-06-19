// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q83: Carbon credits trading platform.
// Line-by-line comments are included for learning.
contract CarbonCreditsTrading {
    mapping(address => uint256) public credits;

    event Issued(address indexed to, uint256 amount);
    event Traded(address indexed from, address indexed to, uint256 amount);

    function issue(address to, uint256 amount) external {
        // Issue credits to a participant.
        credits[to] += amount;
        emit Issued(to, amount);
    }

    function trade(address to, uint256 amount) external {
        // Transfer credits to another participant.
        require(credits[msg.sender] >= amount, "Insufficient");
        credits[msg.sender] -= amount;
        credits[to] += amount;
        emit Traded(msg.sender, to, amount);
    }
}
