// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q124: Cross-chain bridge stub.
// Line-by-line comments are included for learning.
contract CrossChainBridgeStub {
    event Locked(address indexed user, uint256 amount, bytes32 destChain);
    event Unlocked(address indexed user, uint256 amount, bytes32 srcChain);

    function lock(bytes32 destChain) external payable {
        // Lock funds and emit event for relayers.
        emit Locked(msg.sender, msg.value, destChain);
    }

    function unlock(address user, uint256 amount, bytes32 srcChain) external {
        // Release funds after verification (stub).
        emit Unlocked(user, amount, srcChain);
        payable(user).transfer(amount);
    }

    receive() external payable {}
}
