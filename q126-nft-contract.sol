// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q126: Non-fungible token (NFT) contract stub.
// Line-by-line comments are included for learning.
contract NftStub {
    mapping(uint256 => address) public ownerOf;
    uint256 public nextTokenId;

    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);

    function mint() external returns (uint256) {
        // Mint a new token.
        uint256 tokenId = nextTokenId++;
        ownerOf[tokenId] = msg.sender;
        emit Transfer(address(0), msg.sender, tokenId);
        return tokenId;
    }
}
