// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q75: Decentralized insurance platform.
// Line-by-line comments are included for learning.
contract InsuranceStub {
    address public admin;

    struct Policy {
        address holder;
        uint256 coverage;
        bool active;
    }

    mapping(uint256 => Policy) public policies;

    event PolicyCreated(uint256 indexed id, address indexed holder);
    event ClaimPaid(uint256 indexed id, uint256 amount);

    constructor() {
        // Set admin.
        admin = msg.sender;
    }

    function createPolicy(uint256 id, uint256 coverage) external {
        // Create a policy record.
        require(policies[id].holder == address(0), "Exists");
        policies[id] = Policy({ holder: msg.sender, coverage: coverage, active: true });
        emit PolicyCreated(id, msg.sender);
    }

    function payClaim(uint256 id, uint256 amount) external {
        // Admin pays out claims.
        require(msg.sender == admin, "Only admin");
        Policy storage p = policies[id];
        require(p.active, "Inactive");
        require(amount <= p.coverage, "Too much");
        p.active = false;
        payable(p.holder).transfer(amount);
        emit ClaimPaid(id, amount);
    }
}
