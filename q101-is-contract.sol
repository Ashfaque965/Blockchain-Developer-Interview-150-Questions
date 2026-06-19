// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q101: Check if an address is a contract.
// Line-by-line comments are included for learning.
contract IsContractChecker {
    function isContract(address account) external view returns (bool) {
        // Get size of code at the address.
        uint256 size;
        assembly {
            size := extcodesize(account)
        }
        // If code size > 0, it's a contract.
        return size > 0;
    }
}
