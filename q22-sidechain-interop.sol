// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q22: Sidechain interoperability stub.
// Models a bridge contract that locks tokens on mainnet.
// Line-by-line comments are included for learning.
interface IERC20 {
    // Transfer tokens from a user into the bridge.
    function transferFrom(address from, address to, uint256 value) external returns (bool);
    // Transfer tokens from the bridge to a user.
    function transfer(address to, uint256 value) external returns (bool);
}

contract SidechainBridge {
    // ERC-20 token being bridged.
    IERC20 public token;
    // Bridge operator (trusted in this stub).
    address public operator;

    event Locked(address indexed user, uint256 amount, bytes32 sidechainTxId);
    event Unlocked(address indexed user, uint256 amount, bytes32 sidechainTxId);

    constructor(address tokenAddress) {
        // Set token and operator.
        token = IERC20(tokenAddress);
        operator = msg.sender;
    }

    function lock(uint256 amount, bytes32 sidechainTxId) external {
        // Lock tokens on mainnet and emit a sidechain reference.
        require(token.transferFrom(msg.sender, address(this), amount), "Transfer failed");
        // Emit lock event for relayers.
        emit Locked(msg.sender, amount, sidechainTxId);
    }

    function unlock(address user, uint256 amount, bytes32 sidechainTxId) external {
        // Operator releases tokens when sidechain burn is proven.
        require(msg.sender == operator, "Only operator");
        require(token.transfer(user, amount), "Transfer failed");
        // Emit unlock event for auditability.
        emit Unlocked(user, amount, sidechainTxId);
    }
}
