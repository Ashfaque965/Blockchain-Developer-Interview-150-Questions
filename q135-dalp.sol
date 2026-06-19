// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q135: Decentralized autonomous liquidity pool (DALP) stub.
// Line-by-line comments are included for learning.
contract DalpStub {
    mapping(address => uint256) public liquidity;

    event Added(address indexed provider, uint256 amount);

    function addLiquidity() external payable {
        // Add liquidity to the pool.
        liquidity[msg.sender] += msg.value;
        emit Added(msg.sender, msg.value);
    }
}
