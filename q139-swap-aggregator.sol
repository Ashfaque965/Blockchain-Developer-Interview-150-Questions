// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q139: Token swap aggregator stub.
// Line-by-line comments are included for learning.
contract SwapAggregatorStub {
    event RouteSelected(address indexed user, bytes32 routeId);

    function selectRoute(bytes32 routeId) external {
        // Emit selected route for off-chain execution.
        emit RouteSelected(msg.sender, routeId);
    }
}
