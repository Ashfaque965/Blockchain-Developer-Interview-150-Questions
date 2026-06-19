// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q143: Decentralized job marketplace stub.
// Line-by-line comments are included for learning.
contract JobMarketplaceStub {
    struct Job {
        address poster;
        uint256 budget;
        bool open;
    }

    mapping(uint256 => Job) public jobs;

    event JobPosted(uint256 indexed id, uint256 budget);

    function postJob(uint256 id) external payable {
        // Post a new job with escrowed budget.
        jobs[id] = Job({ poster: msg.sender, budget: msg.value, open: true });
        emit JobPosted(id, msg.value);
    }
}
