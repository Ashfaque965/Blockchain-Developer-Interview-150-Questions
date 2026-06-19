// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q73: Supply chain management system.
// Line-by-line comments are included for learning.
contract SupplyChainTrack {
    enum Status { Created, InTransit, Delivered }

    struct Item {
        string name;
        Status status;
        address owner;
    }

    mapping(bytes32 => Item) public items;

    event ItemCreated(bytes32 indexed id, string name);
    event StatusUpdated(bytes32 indexed id, Status status);

    function createItem(bytes32 id, string calldata name) external {
        // Create a new item.
        require(items[id].owner == address(0), "Exists");
        items[id] = Item({ name: name, status: Status.Created, owner: msg.sender });
        emit ItemCreated(id, name);
    }

    function updateStatus(bytes32 id, Status status) external {
        // Update item status.
        require(items[id].owner == msg.sender, "Not owner");
        items[id].status = status;
        emit StatusUpdated(id, status);
    }
}
