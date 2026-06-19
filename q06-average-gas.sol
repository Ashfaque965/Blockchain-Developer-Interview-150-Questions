// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q6: Solidity-only stub.
// Average gas price over time requires historical transaction access,
// which is not available inside Solidity.
// Line-by-line comments are included for learning.
contract GasPriceStats {
    // Accumulated gas prices recorded by an indexer.
    uint256 public totalGasPrice;
    // Count of recorded transactions.
    uint256 public txCount;

    function recordGasPrice(uint256 gasPrice) external {
        // Off-chain indexer would call this for each tx in a range.
        // Add this gas price to the total.
        totalGasPrice += gasPrice;
        // Increment count.
        txCount += 1;
    }

    function averageGasPrice() external view returns (uint256) {
        // Avoid division by zero.
        if (txCount == 0) return 0;
        // Integer division for average.
        return totalGasPrice / txCount;
    }
}
