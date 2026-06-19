// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q130: Stablecoin contract stub.
// Line-by-line comments are included for learning.
contract StablecoinStub {
    mapping(address => uint256) public balanceOf;
    uint256 public totalSupply;

    event Minted(address indexed to, uint256 amount);

    function mint(address to, uint256 amount) external {
        // Mint stablecoins to an address.
        balanceOf[to] += amount;
        totalSupply += amount;
        emit Minted(to, amount);
    }
}
