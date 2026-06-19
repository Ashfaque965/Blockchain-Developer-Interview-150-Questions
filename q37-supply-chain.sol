// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q37: Supply chain management system.
// Line-by-line comments are included for learning.
contract SupplyChain {
    // Item lifecycle statuses.
    enum Status { Created, InTransit, Delivered }

    // Item data tracked on-chain.
    struct Item {
        // Item name or SKU.
        string name;
        // Current status.
        Status status;
        // Current owner.
        address owner;
    }

    // Item id => item data.
    mapping(bytes32 => Item) public items;

    event ItemCreated(bytes32 indexed id, string name);
    event StatusUpdated(bytes32 indexed id, Status status, address indexed owner);

    function createItem(bytes32 id, string calldata name) external {
        // Register a new item.
        require(items[id].owner == address(0), "Exists");
        // Store item data.
        items[id] = Item({ name: name, status: Status.Created, owner: msg.sender });
        // Emit creation event.
        emit ItemCreated(id, name);
    }

    function updateStatus(bytes32 id, Status status) external {
        // Owner updates item status.
        require(items[id].owner == msg.sender, "Not owner");
        // Update status field.
        items[id].status = status;
        // Emit status update.
        emit StatusUpdated(id, status, msg.sender);
    }
}
