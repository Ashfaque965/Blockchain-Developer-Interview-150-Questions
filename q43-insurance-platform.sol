// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q43: Blockchain-based insurance platform.
// Line-by-line comments are included for learning.
contract InsurancePlatform {
    address public admin;

    struct Policy {
        address holder;
        uint256 premium;
        uint256 coverage;
        bool active;
    }

    mapping(uint256 => Policy) public policies;

    event PolicyCreated(uint256 indexed policyId, address indexed holder);
    event ClaimPaid(uint256 indexed policyId, uint256 amount);

    constructor() {
        // Set deployer as admin.
        admin = msg.sender;
    }

    function createPolicy(uint256 policyId, uint256 coverage) external payable {
        // Create and fund a policy.
        require(policies[policyId].holder == address(0), "Exists");
        policies[policyId] = Policy({
            holder: msg.sender,
            premium: msg.value,
            coverage: coverage,
            active: true
        });
        emit PolicyCreated(policyId, msg.sender);
    }

    function payClaim(uint256 policyId, uint256 amount) external {
        // Admin pays out claims.
        require(msg.sender == admin, "Only admin");
        Policy storage policy = policies[policyId];
        require(policy.active, "Inactive");
        require(amount <= policy.coverage, "Too much");
        policy.active = false;
        payable(policy.holder).transfer(amount);
        emit ClaimPaid(policyId, amount);
    }
}
