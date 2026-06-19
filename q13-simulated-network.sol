// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q13: Blockchain network simulation stub.
// Solidity cannot simulate multi-node networking; this models consensus state.
// Line-by-line comments are included for learning.
contract ConsensusSimulation {
    // Node descriptor for the simulated network.
    struct Node {
        // Node identifier address.
        address id;
        // Stake weight for PoS selection.
        uint256 stake;
        // Whether the node is active.
        bool active;
    }

    // List of nodes participating.
    Node[] public nodes;
    // Counter for proposed blocks.
    uint256 public lastBlockId;

    event BlockProposed(uint256 blockId, address indexed proposer);

    function addNode(address id, uint256 stake) external {
        // Register a node with a stake value.
        // Push into the nodes array.
        nodes.push(Node({ id: id, stake: stake, active: true }));
    }

    function proposeBlock(uint256 rand) external {
        // PoS-style proposer selection using provided randomness.
        // Sum stakes of active nodes.
        uint256 total;
        for (uint256 i = 0; i < nodes.length; i++) {
            if (nodes[i].active) total += nodes[i].stake;
        }
        // Ensure there is at least one active node.
        require(total > 0, "No active nodes");
        // Reduce random value into range.
        uint256 r = rand % total;
        // Default proposer.
        address proposer = address(0);
        for (uint256 i = 0; i < nodes.length; i++) {
            if (!nodes[i].active) continue;
            if (r < nodes[i].stake) {
                proposer = nodes[i].id;
                break;
            }
            r -= nodes[i].stake;
        }
        // Emit an event for the selected proposer.
        // Increment block counter.
        lastBlockId += 1;
        // Emit block proposal event.
        emit BlockProposed(lastBlockId, proposer);
    }
}
