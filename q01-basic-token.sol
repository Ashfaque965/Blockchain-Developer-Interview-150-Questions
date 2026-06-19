// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q1:  Basic token implementation.
// Minimal ERC-20 style token for interview purposes.
// Line-by-line comments are included for learning.
contract BasicToken {
    // Token metadata.
    // Human-readable name.
    string public name = "BasicToken";
    // Short ticker symbol.
    string public symbol = "BTK";
    // Token precision in decimal places.
    uint8 public decimals = 18;
    // Total minted supply.
    uint256 public totalSupply;

    // Account balances.
    mapping(address => uint256) public balanceOf;
    // Allowances: owner => (spender => amount).
    mapping(address => mapping(address => uint256)) public allowance;

    // Emitted when tokens move between accounts.
    event Transfer(address indexed from, address indexed to, uint256 value);
    // Emitted when an allowance is set.
    event Approval(address indexed owner, address indexed spender, uint256 value);

    constructor(uint256 initialSupply) {
        // Mint initial supply to the deployer.
        _mint(msg.sender, initialSupply);
    }

    function transfer(address to, uint256 value) external returns (bool) {
        // Move tokens from caller to recipient.
        _transfer(msg.sender, to, value);
        // Return true per ERC-20 style.
        return true;
    }

    function approve(address spender, uint256 value) external returns (bool) {
        // Allow spender to transfer up to value on caller's behalf.
        allowance[msg.sender][spender] = value;
        // Log the approval for off-chain indexing.
        emit Approval(msg.sender, spender, value);
        // Return true per ERC-20 style.
        return true;
    }

    function transferFrom(address from, address to, uint256 value) external returns (bool) {
        // Spend allowance and move tokens.
        uint256 currentAllowance = allowance[from][msg.sender];
        // Ensure allowance is sufficient.
        require(currentAllowance >= value, "Allowance too low");
        // Decrease allowance.
        allowance[from][msg.sender] = currentAllowance - value;
        // Perform balance transfer.
        _transfer(from, to, value);
        // Return true per ERC-20 style.
        return true;
    }

    function _transfer(address from, address to, uint256 value) internal {
        // Internal balance updates with safety checks.
        // Disallow zero address recipient.
        require(to != address(0), "Zero address");
        // Load sender balance once.
        uint256 fromBalance = balanceOf[from];
        // Ensure sender can pay.
        require(fromBalance >= value, "Balance too low");
        // Deduct from sender.
        balanceOf[from] = fromBalance - value;
        // Credit recipient.
        balanceOf[to] += value;
        // Emit transfer event.
        emit Transfer(from, to, value);
    }

    function _mint(address to, uint256 value) internal {
        // Create new tokens and credit receiver.
        // Disallow zero address.
        require(to != address(0), "Zero address");
        // Increase total supply.
        totalSupply += value;
        // Credit recipient.
        balanceOf[to] += value;
        // Emit mint as transfer from zero address.
        emit Transfer(address(0), to, value);
    }
}
