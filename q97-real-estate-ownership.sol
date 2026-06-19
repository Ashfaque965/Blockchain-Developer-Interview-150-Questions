// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q97: Real estate ownership and transfers.
// Line-by-line comments are included for learning.
contract RealEstateOwnership {
    mapping(uint256 => address) public ownerOf;

    event Transferred(uint256 indexed propertyId, address indexed to);

    function register(uint256 propertyId) external {
        // Register property to sender.
        require(ownerOf[propertyId] == address(0), "Exists");
        ownerOf[propertyId] = msg.sender;
    }

    function transfer(uint256 propertyId, address to) external {
        // Transfer property ownership.
        require(ownerOf[propertyId] == msg.sender, "Not owner");
        ownerOf[propertyId] = to;
        emit Transferred(propertyId, to);
    }
}
