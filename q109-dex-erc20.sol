// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q109: Decentralized exchange for ERC-20 tokens (stub).
// Line-by-line comments are included for learning.
interface IERC20Mini {
    function transferFrom(address from, address to, uint256 value) external returns (bool);
    function transfer(address to, uint256 value) external returns (bool);
}

contract DexErc20Stub {
    IERC20Mini public tokenA;
    IERC20Mini public tokenB;

    constructor(address a, address b) {
        // Set token addresses.
        tokenA = IERC20Mini(a);
        tokenB = IERC20Mini(b);
    }

    function swapAForB(uint256 amountA) external {
        // Swap token A for token B at 1:1 (stub).
        require(tokenA.transferFrom(msg.sender, address(this), amountA), "A transfer failed");
        require(tokenB.transfer(msg.sender, amountA), "B transfer failed");
    }
}
