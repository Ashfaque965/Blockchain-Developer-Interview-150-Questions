// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q134: Lottery using verifiable random function (stub).
// Line-by-line comments are included for learning.
contract VrfLotteryStub {
    address public owner;
    address[] public players;

    event Entered(address indexed player);
    event Winner(address indexed winner);

    constructor() {
        // Set owner.
        owner = msg.sender;
    }

    function enter() external payable {
        // Enter lottery.
        require(msg.value > 0, "No stake");
        players.push(msg.sender);
        emit Entered(msg.sender);
    }

    function fulfillRandom(uint256 rand) external {
        // Use VRF result to pick winner (stub).
        require(msg.sender == owner, "Only owner");
        uint256 index = rand % players.length;
        address winner = players[index];
        emit Winner(winner);
        payable(winner).transfer(address(this).balance);
        delete players;
    }
}
