// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q121: Token swap between two ERC-20 tokens (stub).
// Line-by-line comments are included for learning.
interface IERC20Swap {
    function transferFrom(address from, address to, uint256 value) external returns (bool);
    function transfer(address to, uint256 value) external returns (bool);
}

contract TokenSwap {
    IERC20Swap public tokenA;
    IERC20Swap public tokenB;

    constructor(address a, address b) {
        // Set token addresses.
        tokenA = IERC20Swap(a);
        tokenB = IERC20Swap(b);
    }

    function swap(uint256 amountA) external {
        // Swap token A for token B at 1:1 (stub).
        require(tokenA.transferFrom(msg.sender, address(this), amountA), "A transfer failed");
        require(tokenB.transfer(msg.sender, amountA), "B transfer failed");
    }
}
