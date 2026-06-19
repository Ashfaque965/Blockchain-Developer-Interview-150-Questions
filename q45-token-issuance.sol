// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q45: Token issuance and distribution platform.
// Line-by-line comments are included for learning.
contract TokenIssuer {
    mapping(address => uint256) public balances;
    uint256 public totalSupply;

    event Issued(address indexed to, uint256 amount);

    function issue(address to, uint256 amount) external {
        // Mint new tokens to a recipient.
        balances[to] += amount;
        totalSupply += amount;
        emit Issued(to, amount);
    }
}
