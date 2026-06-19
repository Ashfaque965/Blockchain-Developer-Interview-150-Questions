// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q133: AMM-based DEX stub.
// Line-by-line comments are included for learning.
contract AmmDexStub {
    uint256 public reserveA;
    uint256 public reserveB;

    event Swapped(uint256 amountIn, uint256 amountOut);

    function swap(uint256 amountIn) external {
        // Constant product swap.
        uint256 amountOut = (amountIn * reserveB) / (reserveA + amountIn);
        reserveA += amountIn;
        reserveB -= amountOut;
        emit Swapped(amountIn, amountOut);
    }
}
