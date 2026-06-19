// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q123: Gasless transfer (meta-transaction) stub.
// Line-by-line comments are included for learning.
contract GaslessTransferStub {
    mapping(address => uint256) public balanceOf;

    event Transfer(address indexed from, address indexed to, uint256 amount);

    function executeTransfer(address from, address to, uint256 amount, bytes calldata signature) external {
        // Relayer submits signed transfer.
        require(signature.length > 0, "Bad sig");
        require(balanceOf[from] >= amount, "Insufficient");
        balanceOf[from] -= amount;
        balanceOf[to] += amount;
        emit Transfer(from, to, amount);
    }
}
