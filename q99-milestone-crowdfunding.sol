// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q99: Milestone-based crowdfunding platform.
// Line-by-line comments are included for learning.
contract MilestoneCrowdfunding {
    address public creator;
    uint256 public goal;
    uint256 public raised;
    uint256 public milestone;

    event Contributed(address indexed contributor, uint256 amount);
    event MilestonePaid(uint256 amount);

    constructor(uint256 _goal, uint256 _milestone) {
        // Initialize campaign.
        creator = msg.sender;
        goal = _goal;
        milestone = _milestone;
    }

    function contribute() external payable {
        // Contribute funds.
        raised += msg.value;
        emit Contributed(msg.sender, msg.value);
    }

    function releaseMilestone() external {
        // Release a milestone payment to creator.
        require(msg.sender == creator, "Only creator");
        require(raised >= milestone, "Not enough");
        raised -= milestone;
        payable(creator).transfer(milestone);
        emit MilestonePaid(milestone);
    }
}
