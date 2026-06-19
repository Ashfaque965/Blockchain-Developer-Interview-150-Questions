// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q14: Simple DEX for ERC-20 tokens (constant product AMM).
// Line-by-line comments are included for learning.
interface IERC20 {
    // Transfer tokens from another address.
    function transferFrom(address from, address to, uint256 value) external returns (bool);
    // Transfer tokens to an address.
    function transfer(address to, uint256 value) external returns (bool);
    // Read balance of an address.
    function balanceOf(address owner) external view returns (uint256);
}

contract SimpleDex {
    // Token pair for the pool.
    IERC20 public tokenA;
    IERC20 public tokenB;

    // Constant-product reserves (not accounting for fees).
    uint256 public reserveA;
    uint256 public reserveB;

    constructor(address a, address b) {
        // Set token addresses.
        tokenA = IERC20(a);
        tokenB = IERC20(b);
    }

    function addLiquidity(uint256 amountA, uint256 amountB) external {
        // Deposit both tokens into the pool.
        require(tokenA.transferFrom(msg.sender, address(this), amountA), "A transfer failed");
        require(tokenB.transferFrom(msg.sender, address(this), amountB), "B transfer failed");
        // Update reserves after transfer.
        reserveA += amountA;
        reserveB += amountB;
    }

    function swapAForB(uint256 amountAIn, uint256 minBOut) external {
        // Swap token A in for token B out.
        require(tokenA.transferFrom(msg.sender, address(this), amountAIn), "A transfer failed");
        // Compute output using constant-product formula (no fees).
        uint256 amountBOut = (amountAIn * reserveB) / (reserveA + amountAIn);
        require(amountBOut >= minBOut, "Slippage");
        // Update reserves.
        reserveA += amountAIn;
        reserveB -= amountBOut;
        // Transfer output to trader.
        require(tokenB.transfer(msg.sender, amountBOut), "B transfer failed");
    }

    function swapBForA(uint256 amountBIn, uint256 minAOut) external {
        // Swap token B in for token A out.
        require(tokenB.transferFrom(msg.sender, address(this), amountBIn), "B transfer failed");
        // Compute output using constant-product formula (no fees).
        uint256 amountAOut = (amountBIn * reserveA) / (reserveB + amountBIn);
        require(amountAOut >= minAOut, "Slippage");
        // Update reserves.
        reserveB += amountBIn;
        reserveA -= amountAOut;
        // Transfer output to trader.
        require(tokenA.transfer(msg.sender, amountAOut), "A transfer failed");
    }
}
