// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q41: Privacy-preserving DEX stub (ring signatures + stealth addresses).
// Line-by-line comments are included for learning.
contract PrivateDexStub {
    // Store a stealth address mapping for deposits.
    mapping(address => address) public stealthRecipient;

    event Deposit(address indexed from, address indexed stealthTo, uint256 amount);

    function setStealthRecipient(address stealthTo) external {
        // Set a stealth address for the caller.
        stealthRecipient[msg.sender] = stealthTo;
    }

    function deposit() external payable {
        // Deposit funds to the caller's stealth address (off-chain spend).
        address stealthTo = stealthRecipient[msg.sender];
        require(stealthTo != address(0), "No stealth addr");
        emit Deposit(msg.sender, stealthTo, msg.value);
    }
}
