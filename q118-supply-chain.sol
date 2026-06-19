// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q118: Supply chain management system.
// Line-by-line comments are included for learning.
contract SupplyChainSimple {
    enum Status { Created, InTransit, Delivered }

    struct Item {
        string name;
        Status status;
    }

    mapping(bytes32 => Item) public items;

    function create(bytes32 id, string calldata name) external {
        // Create an item.
        items[id] = Item({ name: name, status: Status.Created });
    }

    function update(bytes32 id, Status status) external {
        // Update item status.
        items[id].status = status;
    }
}
