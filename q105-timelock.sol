// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q105: Time-locked contract for withdrawals.
// Line-by-line comments are included for learning.
contract TimeLock {
    address public beneficiary;
    uint256 public unlockTime;

    constructor(address _beneficiary, uint256 delay) payable {
        // Set beneficiary and unlock timestamp.
        beneficiary = _beneficiary;
        unlockTime = block.timestamp + delay;
    }

    function withdraw() external {
        // Only beneficiary can withdraw.
        require(msg.sender == beneficiary, "Not beneficiary");
        // Require time lock to pass.
        require(block.timestamp >= unlockTime, "Locked");
        payable(beneficiary).transfer(address(this).balance);
    }
}
