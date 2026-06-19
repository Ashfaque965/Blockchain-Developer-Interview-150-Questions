// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q7: Solidity-only toy consensus simulations.
// Line-by-line comments are included for learning.
contract ConsensusToy {
    // Simple validator definition for PoS selection.
    struct Validator {
        // Validator address.
        address id;
        // Stake weight.
        uint256 stake;
    }

    // Active validators list.
    Validator[] public validators;

    function addValidator(address id, uint256 stake) external {
        // Add a validator with stake weight.
        // Append to the validators list.
        validators.push(Validator({ id: id, stake: stake }));
    }

    function pickValidator(uint256 rand) external view returns (address) {
        // Weighted pick by stake using provided pseudo-random input.
        // Compute total stake.
        uint256 total;
        for (uint256 i = 0; i < validators.length; i++) {
            total += validators[i].stake;
        }
        // Map random value into [0, total).
        uint256 r = rand % total;
        for (uint256 i = 0; i < validators.length; i++) {
            if (r < validators[i].stake) return validators[i].id;
            r -= validators[i].stake;
        }
        // Fallback if list is empty.
        return address(0);
    }

    function powHash(bytes memory data, uint256 nonce) external pure returns (bytes32) {
        // Toy PoW hash; difficulty check would be off-chain.
        // Hash the data with a nonce.
        return keccak256(abi.encodePacked(data, nonce));
    }
}
