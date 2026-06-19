// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q51: Decentralized marketplace with escrow.
// Line-by-line comments are included for learning.
contract MarketplaceEscrow {
    address public admin;

    struct Order {
        address buyer;
        address seller;
        uint256 amount;
        bool released;
    }

    mapping(uint256 => Order) public orders;

    event OrderCreated(uint256 indexed orderId, address indexed buyer, address indexed seller, uint256 amount);
    event Released(uint256 indexed orderId);

    constructor() {
        // Set admin to deployer.
        admin = msg.sender;
    }

    function createOrder(uint256 orderId, address seller) external payable {
        // Create an escrowed order.
        require(orders[orderId].buyer == address(0), "Exists");
        orders[orderId] = Order({ buyer: msg.sender, seller: seller, amount: msg.value, released: false });
        emit OrderCreated(orderId, msg.sender, seller, msg.value);
    }

    function release(uint256 orderId) external {
        // Release escrow to seller.
        Order storage o = orders[orderId];
        require(msg.sender == o.buyer || msg.sender == admin, "Not allowed");
        require(!o.released, "Released");
        o.released = true;
        payable(o.seller).transfer(o.amount);
        emit Released(orderId);
    }
}
