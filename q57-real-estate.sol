// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q57: Real estate platform stub.
// Line-by-line comments are included for learning.
contract RealEstatePlatform {
    struct Listing {
        address seller;
        uint256 price;
        bool sold;
    }

    mapping(uint256 => Listing) public listings;

    event Listed(uint256 indexed listingId, address indexed seller, uint256 price);
    event Sold(uint256 indexed listingId, address indexed buyer, uint256 price);

    function listProperty(uint256 listingId, uint256 price) external {
        // Create a property listing.
        require(listings[listingId].seller == address(0), "Exists");
        listings[listingId] = Listing({ seller: msg.sender, price: price, sold: false });
        emit Listed(listingId, msg.sender, price);
    }

    function buy(uint256 listingId) external payable {
        // Purchase a listed property.
        Listing storage listing = listings[listingId];
        require(!listing.sold, "Sold");
        require(msg.value == listing.price, "Wrong price");
        listing.sold = true;
        payable(listing.seller).transfer(msg.value);
        emit Sold(listingId, msg.sender, msg.value);
    }
}
