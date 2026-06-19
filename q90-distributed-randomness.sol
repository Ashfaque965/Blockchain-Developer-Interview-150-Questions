// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q90: Distributed randomness protocol stub.
// Line-by-line comments are included for learning.
contract DistributedRandomnessStub {
    mapping(bytes32 => uint256) public contributions;

    event Contributed(bytes32 indexed roundId, address indexed participant, uint256 value);

    function contribute(bytes32 roundId, uint256 value) external {
        // Record randomness contribution.
        contributions[roundId] ^= value;
        emit Contributed(roundId, msg.sender, value);
    }

    function random(bytes32 roundId) external view returns (uint256) {
        // Return aggregated randomness.
        return contributions[roundId];
    }
}
