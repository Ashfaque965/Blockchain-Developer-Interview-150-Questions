// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q35: Decentralized prediction market.
// Line-by-line comments are included for learning.
contract PredictionMarket {
    // Oracle resolves the market.
    address public oracle;
    // Market question and deadline.
    string public question;
    uint256 public deadline;

    mapping(address => uint256) public yesBets;
    mapping(address => uint256) public noBets;
    uint256 public totalYes;
    uint256 public totalNo;
    bool public resolved;
    bool public outcomeYes;

    constructor(address _oracle, string memory _question, uint256 duration) {
        // Initialize market.
        // Store oracle.
        oracle = _oracle;
        // Store market question.
        question = _question;
        // Set close time.
        deadline = block.timestamp + duration;
    }

    function betYes() external payable {
        // Place a YES bet.
        require(block.timestamp < deadline, "Market closed");
        // Increase total YES pool.
        totalYes += msg.value;
        // Record user YES stake.
        yesBets[msg.sender] += msg.value;
    }

    function betNo() external payable {
        // Place a NO bet.
        require(block.timestamp < deadline, "Market closed");
        // Increase total NO pool.
        totalNo += msg.value;
        // Record user NO stake.
        noBets[msg.sender] += msg.value;
    }

    function resolve(bool yesWon) external {
        // Oracle finalizes the outcome.
        require(msg.sender == oracle, "Only oracle");
        require(!resolved, "Resolved");
        // Mark market resolved.
        resolved = true;
        // Store outcome.
        outcomeYes = yesWon;
    }

    function claim() external {
        // Claim payout proportional to stake.
        require(resolved, "Not resolved");
        // Calculate total pool.
        uint256 pool = totalYes + totalNo;
        if (outcomeYes && yesBets[msg.sender] > 0) {
            // Payout is proportional to YES stake.
            uint256 payout = (pool * yesBets[msg.sender]) / totalYes;
            // Zero out stake to prevent double claim.
            yesBets[msg.sender] = 0;
            // Transfer payout.
            payable(msg.sender).transfer(payout);
            return;
        }
        if (!outcomeYes && noBets[msg.sender] > 0) {
            // Payout is proportional to NO stake.
            uint256 payout = (pool * noBets[msg.sender]) / totalNo;
            // Zero out stake to prevent double claim.
            noBets[msg.sender] = 0;
            // Transfer payout.
            payable(msg.sender).transfer(payout);
        }
    }
}
