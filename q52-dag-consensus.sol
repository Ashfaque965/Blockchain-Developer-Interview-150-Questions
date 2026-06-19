// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q52: DAG consensus stub.
// Line-by-line comments are included for learning.
contract DagConsensusStub {
    struct Vertex {
        bytes32 id;
        bytes32[] parents;
    }

    mapping(bytes32 => Vertex) public vertices;

    event VertexAdded(bytes32 indexed id);

    function addVertex(bytes32 id, bytes32[] calldata parents) external {
        // Add a vertex with parent references.
        require(vertices[id].id == bytes32(0), "Exists");
        vertices[id] = Vertex({ id: id, parents: parents });
        emit VertexAdded(id);
    }
}
