// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q154: Supply chain financing platform stub.
// Line-by-line comments are included for learning.
contract SupplyChainFinancingStub {
    mapping(address => uint256) public receivables;

    event Financed(address indexed supplier, uint256 amount);

    function finance(uint256 amount) external {
        // Record financing against receivables.
        receivables[msg.sender] += amount;
        emit Financed(msg.sender, amount);
    }
}
