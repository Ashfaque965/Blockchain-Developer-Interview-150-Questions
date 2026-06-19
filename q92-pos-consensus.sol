// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q92: Proof-of-stake consensus stub.
// Line-by-line comments are included for learning.
contract PosConsensusSimple {
    mapping(address => uint256) public stake;
    uint256 public totalStake;

    event Staked(address indexed validator, uint256 amount);

    function stakeTokens() external payable {
        // Stake ETH as a placeholder.
        stake[msg.sender] += msg.value;
        totalStake += msg.value;
        emit Staked(msg.sender, msg.value);
    }
}
