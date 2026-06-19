// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q24: Dynamic pricing model for decentralized storage.
// Line-by-line comments are included for learning.
contract StoragePricing {
    // Base price for storage (e.g., per GB).
    uint256 public basePrice;
    // Utilization in percent, 0..100.
    uint256 public utilization; // 0..100

    constructor(uint256 _basePrice) {
        // Initialize base price.
        basePrice = _basePrice;
    }

    function setUtilization(uint256 percent) external {
        // Update utilization (would be oracle-driven in practice).
        require(percent <= 100, "Invalid percent");
        // Store the new utilization value.
        utilization = percent;
    }

    function pricePerGb() external view returns (uint256) {
        // Price scales linearly with utilization.
        // basePrice * (1 + utilization/100).
        return basePrice + (basePrice * utilization) / 100;
    }
}
