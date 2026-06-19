// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q122: Token vesting contract.
// Line-by-line comments are included for learning.
contract TokenVesting {
    address public beneficiary;
    uint256 public start;
    uint256 public duration;
    uint256 public released;

    constructor(address _beneficiary, uint256 _duration) payable {
        // Set beneficiary and vesting schedule.
        beneficiary = _beneficiary;
        start = block.timestamp;
        duration = _duration;
    }

    function release() external {
        // Release vested ETH to beneficiary.
        require(msg.sender == beneficiary, "Not beneficiary");
        uint256 vested = (address(this).balance + released) * (block.timestamp - start) / duration;
        uint256 releasable = vested - released;
        released += releasable;
        payable(beneficiary).transfer(releasable);
    }
}
