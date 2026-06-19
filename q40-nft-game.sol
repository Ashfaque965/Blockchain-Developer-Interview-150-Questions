// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q40: Blockchain-based game using NFTs.
// Line-by-line comments are included for learning.
contract NftGame {
    // Collection metadata.
    string public name = "GameItem";
    string public symbol = "GMI";
    // Incrementing token id.
    uint256 public nextTokenId;

    // Minimal ERC-721 ownership mappings.
    mapping(uint256 => address) public ownerOf;
    mapping(address => uint256) public balanceOf;

    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);

    function mint() external returns (uint256) {
        // Mint a new unique item to the caller.
        // Capture current token id.
        uint256 tokenId = nextTokenId;
        // Increment for next mint.
        nextTokenId += 1;
        // Assign ownership.
        ownerOf[tokenId] = msg.sender;
        // Increase owner balance.
        balanceOf[msg.sender] += 1;
        // Emit ERC-721 Transfer event.
        emit Transfer(address(0), msg.sender, tokenId);
        // Return new token id.
        return tokenId;
    }

    function transferFrom(address from, address to, uint256 tokenId) external {
        // Transfer requires sender to be the owner (no approvals in this stub).
        require(ownerOf[tokenId] == from, "Not owner");
        require(msg.sender == from, "Not approved");
        // Move ownership.
        ownerOf[tokenId] = to;
        // Update balances.
        balanceOf[from] -= 1;
        balanceOf[to] += 1;
        // Emit transfer event.
        emit Transfer(from, to, tokenId);
    }
}
