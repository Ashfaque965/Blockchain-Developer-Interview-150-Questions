// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q80: Threshold signature scheme stub.
// Line-by-line comments are included for learning.
contract ThresholdSignatureStub {
    mapping(bytes32 => uint256) public partials;

    event PartialSubmitted(bytes32 indexed msgHash, address indexed signer);

    function submitPartial(bytes32 msgHash) external {
        // Record partial signature count.
        partials[msgHash] += 1;
        emit PartialSubmitted(msgHash, msg.sender);
    }
}
