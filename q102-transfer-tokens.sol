// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q102: Transfer tokens between addresses.
// Line-by-line comments are included for learning.
contract TokenTransfer {
    mapping(address => uint256) public balanceOf;

    event Transfer(address indexed from, address indexed to, uint256 amount);

    function transfer(address to, uint256 amount) external returns (bool) {
        // Check sender balance.
        require(balanceOf[msg.sender] >= amount, "Insufficient");
        // Deduct from sender.
        balanceOf[msg.sender] -= amount;
        // Add to recipient.
        balanceOf[to] += amount;
        // Emit transfer event.
        emit Transfer(msg.sender, to, amount);
        return true;
    }
}
