// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q115: Trustless escrow system.
// Line-by-line comments are included for learning.
contract TrustlessEscrow {
    address public buyer;
    address public seller;
    bool public released;

    constructor(address _seller) payable {
        // Initialize escrow with buyer funds.
        buyer = msg.sender;
        seller = _seller;
    }

    function release() external {
        // Buyer releases funds to seller.
        require(msg.sender == buyer, "Only buyer");
        require(!released, "Released");
        released = true;
        payable(seller).transfer(address(this).balance);
    }
}
