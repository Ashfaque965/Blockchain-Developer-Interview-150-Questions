// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q60: NFT DEX stub.
// Line-by-line comments are included for learning.
contract NftDexStub {
    struct Listing {
        address seller;
        uint256 tokenId;
        uint256 price;
        bool active;
    }

    mapping(uint256 => Listing) public listings;

    event Listed(uint256 indexed listingId, address indexed seller, uint256 tokenId, uint256 price);
    event Purchased(uint256 indexed listingId, address indexed buyer);

    function list(uint256 listingId, uint256 tokenId, uint256 price) external {
        // Create a new NFT listing.
        require(!listings[listingId].active, "Active");
        listings[listingId] = Listing({ seller: msg.sender, tokenId: tokenId, price: price, active: true });
        emit Listed(listingId, msg.sender, tokenId, price);
    }

    function buy(uint256 listingId) external payable {
        // Buy an active listing.
        Listing storage l = listings[listingId];
        require(l.active, "Not active");
        require(msg.value == l.price, "Wrong price");
        l.active = false;
        payable(l.seller).transfer(msg.value);
        emit Purchased(listingId, msg.sender);
    }
}
