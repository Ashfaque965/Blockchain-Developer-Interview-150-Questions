// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q55: Decentralized affiliate marketing platform.
// Line-by-line comments are included for learning.
contract AffiliatePlatform {
    mapping(address => uint256) public commissions;

    event CommissionRecorded(address indexed affiliate, uint256 amount);
    event Withdrawn(address indexed affiliate, uint256 amount);

    function recordCommission(address affiliate) external payable {
        // Record commission for an affiliate.
        commissions[affiliate] += msg.value;
        emit CommissionRecorded(affiliate, msg.value);
    }

    function withdraw() external {
        // Affiliate withdraws earned commissions.
        uint256 amount = commissions[msg.sender];
        commissions[msg.sender] = 0;
        emit Withdrawn(msg.sender, amount);
        payable(msg.sender).transfer(amount);
    }
}
