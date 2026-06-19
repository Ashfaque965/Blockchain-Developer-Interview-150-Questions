// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q104: Check balance of a given address.
// Line-by-line comments are included for learning.
contract BalanceChecker {
    function balance(address account) external view returns (uint256) {
        // Return ETH balance of the address.
        return account.balance;
    }
}
