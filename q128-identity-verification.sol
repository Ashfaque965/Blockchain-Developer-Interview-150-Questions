// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q128: Decentralized identity verification with validators stub.
// Line-by-line comments are included for learning.
contract IdentityVerification {
    mapping(address => bool) public validators;
    mapping(address => bool) public verified;

    event Verified(address indexed user);

    function setValidator(address validator, bool value) external {
        // Add or remove a validator.
        validators[validator] = value;
    }

    function verifyUser(address user) external {
        // Validator marks user as verified.
        require(validators[msg.sender], "Not validator");
        verified[user] = true;
        emit Verified(user);
    }
}
