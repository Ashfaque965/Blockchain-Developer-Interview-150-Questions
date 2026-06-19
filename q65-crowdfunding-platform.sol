// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q65: Decentralized crowdfunding platform.
// Line-by-line comments are included for learning.
contract CrowdFundSimple {
    address public creator;
    uint256 public goal;
    uint256 public deadline;
    uint256 public raised;

    mapping(address => uint256) public contributions;

    event Contributed(address indexed contributor, uint256 amount);
    event Withdrawn(address indexed creator, uint256 amount);

    constructor(uint256 _goal, uint256 duration) {
        // Initialize campaign.
        creator = msg.sender;
        goal = _goal;
        deadline = block.timestamp + duration;
    }

    function contribute() external payable {
        // Accept funds while active.
        require(block.timestamp < deadline, "Ended");
        raised += msg.value;
        contributions[msg.sender] += msg.value;
        emit Contributed(msg.sender, msg.value);
    }

    function withdraw() external {
        // Creator withdraws if goal met.
        require(msg.sender == creator, "Only creator");
        require(raised >= goal, "Goal not met");
        payable(creator).transfer(address(this).balance);
        emit Withdrawn(creator, raised);
    }
}
