// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q129: Decentralized marketplace stub.
// Line-by-line comments are included for learning.
contract MarketplaceStub {
    struct Listing {
        address seller;
        uint256 price;
        bool active;
    }

    mapping(uint256 => Listing) public listings;

    event Listed(uint256 indexed id, uint256 price);
    event Bought(uint256 indexed id, address indexed buyer);

    function list(uint256 id, uint256 price) external {
        // Create a listing.
        listings[id] = Listing({ seller: msg.sender, price: price, active: true });
        emit Listed(id, price);
    }

    function buy(uint256 id) external payable {
        // Buy an active listing.
        Listing storage l = listings[id];
        require(l.active, "Inactive");
        require(msg.value == l.price, "Wrong price");
        l.active = false;
        payable(l.seller).transfer(msg.value);
        emit Bought(id, msg.sender);
    }
}
