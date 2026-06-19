// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q69: State channel protocol stub.
// Line-by-line comments are included for learning.
contract StateChannel {
    address public sender;
    address public receiver;
    uint256 public expiry;

    constructor(address _receiver, uint256 duration) payable {
        // Initialize channel.
        sender = msg.sender;
        receiver = _receiver;
        expiry = block.timestamp + duration;
    }

    function close(uint256 amount, bytes calldata signature) external {
        // Close channel with a signed state.
        require(msg.sender == receiver, "Only receiver");
        bytes32 message = keccak256(abi.encodePacked(address(this), amount));
        require(recover(message, signature) == sender, "Bad sig");
        payable(receiver).transfer(amount);
    }

    function refund() external {
        // Refund after expiry.
        require(msg.sender == sender, "Only sender");
        require(block.timestamp >= expiry, "Not expired");
        payable(sender).transfer(address(this).balance);
    }

    function recover(bytes32 message, bytes calldata sig) public pure returns (address) {
        // Recover signer from signature.
        bytes32 ethHash = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", message));
        (bytes32 r, bytes32 s, uint8 v) = split(sig);
        return ecrecover(ethHash, v, r, s);
    }

    function split(bytes calldata sig) internal pure returns (bytes32 r, bytes32 s, uint8 v) {
        // Split signature into r, s, v.
        require(sig.length == 65, "Bad sig len");
        assembly {
            r := calldataload(sig.offset)
            s := calldataload(add(sig.offset, 32))
            v := byte(0, calldataload(add(sig.offset, 64)))
        }
        if (v < 27) v += 27;
    }
}
