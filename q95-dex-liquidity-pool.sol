// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q95: DEX with liquidity pooling model.
// Line-by-line comments are included for learning.
contract LiquidityPoolDex {
    uint256 public reserveA;
    uint256 public reserveB;

    event Swapped(uint256 amountIn, uint256 amountOut);

    function swap(uint256 amountIn) external {
        // Simple constant product swap stub.
        uint256 amountOut = (amountIn * reserveB) / (reserveA + amountIn);
        reserveA += amountIn;
        reserveB -= amountOut;
        emit Swapped(amountIn, amountOut);
    }
}
