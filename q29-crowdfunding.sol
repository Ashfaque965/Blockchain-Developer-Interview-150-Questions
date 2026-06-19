// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q29: Decentralized crowdfunding platform.
// Line-by-line comments are included for learning.
contract CrowdFund {
    // Campaign metadata.
    address public creator;
    uint256 public goal;
    uint256 public deadline;
    uint256 public raised;

    // Contribution tracking per address.
    mapping(address => uint256) public contributions;

    event Contributed(address indexed contributor, uint256 amount);
    event Withdrawn(address indexed creator, uint256 amount);
    event Refunded(address indexed contributor, uint256 amount);

    constructor(uint256 _goal, uint256 duration) {
        // Initialize campaign parameters.
        // Store creator.
        creator = msg.sender;
        // Store funding goal.
        goal = _goal;
        // Store campaign deadline.
        deadline = block.timestamp + duration;
    }

    function contribute() external payable {
        // Accept funds while the campaign is active.
        require(block.timestamp < deadline, "Campaign ended");
        // Increase raised total.
        raised += msg.value;
        // Record contributor amount.
        contributions[msg.sender] += msg.value;
        // Emit contribution event.
        emit Contributed(msg.sender, msg.value);
    }

    function withdraw() external {
        // Creator withdraws if goal met after deadline.
        require(msg.sender == creator, "Only creator");
        require(block.timestamp >= deadline, "Not ended");
        require(raised >= goal, "Goal not met");
        // Emit withdrawal event.
        emit Withdrawn(creator, raised);
        // Transfer all funds to creator.
        payable(creator).transfer(address(this).balance);
    }

    function refund() external {
        // Contributors refund if goal not met.
        require(block.timestamp >= deadline, "Not ended");
        require(raised < goal, "Goal met");
        // Get contributor balance.
        uint256 amount = contributions[msg.sender];
        // Prevent double refunds.
        contributions[msg.sender] = 0;
        // Emit refund event.
        emit Refunded(msg.sender, amount);
        // Transfer refund.
        payable(msg.sender).transfer(amount);
    }
}
