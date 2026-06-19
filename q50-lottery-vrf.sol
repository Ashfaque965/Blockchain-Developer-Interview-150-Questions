// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q50: Decentralized lottery with verifiable randomness stub.
// Line-by-line comments are included for learning.
contract LotteryStub {
    address[] public players;
    address public owner;

    event Entered(address indexed player);
    event WinnerSelected(address indexed winner);

    constructor() {
        // Set owner to deployer.
        owner = msg.sender;
    }

    function enter() external payable {
        // Enter the lottery with a small stake.
        require(msg.value > 0, "No stake");
        players.push(msg.sender);
        emit Entered(msg.sender);
    }

    function pickWinner(uint256 rand) external {
        // Owner selects winner using off-chain randomness.
        require(msg.sender == owner, "Only owner");
        require(players.length > 0, "No players");
        uint256 index = rand % players.length;
        address winner = players[index];
        emit WinnerSelected(winner);
        payable(winner).transfer(address(this).balance);
        delete players;
    }
}
