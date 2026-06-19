// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q112: Lottery contract.
// Line-by-line comments are included for learning.
contract Lottery {
    address public owner;
    address[] public players;

    event Entered(address indexed player);
    event Winner(address indexed winner);

    constructor() {
        // Set owner.
        owner = msg.sender;
    }

    function enter() external payable {
        // Buy a ticket.
        require(msg.value > 0, "No ticket");
        players.push(msg.sender);
        emit Entered(msg.sender);
    }

    function pickWinner(uint256 rand) external {
        // Pick winner with external randomness (stub).
        require(msg.sender == owner, "Only owner");
        uint256 index = rand % players.length;
        address winner = players[index];
        emit Winner(winner);
        payable(winner).transfer(address(this).balance);
        delete players;
    }
}
