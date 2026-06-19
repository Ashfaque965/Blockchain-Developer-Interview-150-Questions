// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q81: Decentralized autonomous marketplace with multi-token model.
// Line-by-line comments are included for learning.
contract MultiTokenMarketplace {
    // Token balances per user and token id.
    mapping(address => mapping(uint256 => uint256)) public balances;

    event Minted(address indexed user, uint256 indexed tokenId, uint256 amount);
    event Purchased(address indexed buyer, address indexed seller, uint256 indexed tokenId, uint256 amount, uint256 price);

    function mint(uint256 tokenId, uint256 amount) external {
        // Mint marketplace credits as multi-tokens.
        balances[msg.sender][tokenId] += amount;
        emit Minted(msg.sender, tokenId, amount);
    }

    function purchase(address seller, uint256 tokenId, uint256 amount, uint256 price) external payable {
        // Simple purchase flow using ETH.
        require(msg.value == price, "Wrong price");
        require(balances[seller][tokenId] >= amount, "Not enough");
        balances[seller][tokenId] -= amount;
        balances[msg.sender][tokenId] += amount;
        payable(seller).transfer(price);
        emit Purchased(msg.sender, seller, tokenId, amount, price);
    }
}
