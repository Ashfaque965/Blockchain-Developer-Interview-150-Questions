// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q87: Gaming platform with NFTs.
// Line-by-line comments are included for learning.
contract GamingNftPlatform {
    mapping(uint256 => address) public ownerOf;
    uint256 public nextTokenId;

    event Minted(address indexed owner, uint256 indexed tokenId);

    function mint() external returns (uint256) {
        // Mint a new in-game asset.
        uint256 tokenId = nextTokenId++;
        ownerOf[tokenId] = msg.sender;
        emit Minted(msg.sender, tokenId);
        return tokenId;
    }
}
