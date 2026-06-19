// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q108: Crowdsale contract.
// Line-by-line comments are included for learning.
contract Crowdsale {
    mapping(address => uint256) public balanceOf;
    uint256 public rate = 1000;

    event Purchased(address indexed buyer, uint256 amount);

    function buy() external payable {
        // Convert ETH to tokens at fixed rate.
        uint256 tokens = msg.value * rate;
        balanceOf[msg.sender] += tokens;
        emit Purchased(msg.sender, tokens);
    }
}
