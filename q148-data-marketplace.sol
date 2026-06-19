// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q148: Decentralized data marketplace stub.
// Line-by-line comments are included for learning.
contract DataMarketplaceStub {
    struct Listing {
        address seller;
        uint256 price;
        bool active;
    }

    mapping(uint256 => Listing) public listings;

    event Listed(uint256 indexed id, uint256 price);

    function list(uint256 id, uint256 price) external {
        // List data for sale.
        listings[id] = Listing({ seller: msg.sender, price: price, active: true });
        emit Listed(id, price);
    }
}
