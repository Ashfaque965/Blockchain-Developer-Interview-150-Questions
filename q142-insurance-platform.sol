// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q142: Decentralized insurance platform stub.
// Line-by-line comments are included for learning.
contract InsurancePlatformSimple {
    address public admin;
    mapping(address => bool) public insured;

    event Insured(address indexed user);
    event Paid(address indexed user, uint256 amount);

    constructor() {
        // Set admin.
        admin = msg.sender;
    }

    function insure(address user) external {
        // Mark a user as insured.
        require(msg.sender == admin, "Only admin");
        insured[user] = true;
        emit Insured(user);
    }

    function pay(address user, uint256 amount) external {
        // Pay out claim to insured user.
        require(msg.sender == admin, "Only admin");
        require(insured[user], "Not insured");
        payable(user).transfer(amount);
        emit Paid(user, amount);
    }

    receive() external payable {}
}
