// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q62: Proof-of-stake consensus stub.
// Line-by-line comments are included for learning.
contract PosConsensusStub {
    // Validator stake balances.
    mapping(address => uint256) public stake;
    // Total stake in the system.
    uint256 public totalStake;

    event Staked(address indexed validator, uint256 amount);
    event ValidatorSelected(address indexed validator, uint256 rand);

    function stakeTokens() external payable {
        // Stake ETH as a placeholder for tokens.
        stake[msg.sender] += msg.value;
        totalStake += msg.value;
        emit Staked(msg.sender, msg.value);
    }

    function selectValidator(uint256 rand) external view returns (address) {
        // Select a validator weighted by stake.
        uint256 r = rand % totalStake;
        uint256 acc = 0;
        // This is a stub; an iterable validator set is omitted.
        if (r < stake[msg.sender]) return msg.sender;
        return address(0);
    }
}
