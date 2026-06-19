// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q149: Decentralized energy trading platform stub.
// Line-by-line comments are included for learning.
contract EnergyTradingStub {
    mapping(address => uint256) public recs;

    event Traded(address indexed from, address indexed to, uint256 amount);

    function trade(address to, uint256 amount) external {
        // Transfer renewable energy certificates.
        require(recs[msg.sender] >= amount, "Insufficient");
        recs[msg.sender] -= amount;
        recs[to] += amount;
        emit Traded(msg.sender, to, amount);
    }
}
