// SPDX-License-Identifier: MIT
// Full question list: see questions.txt
pragma solidity ^0.8.20;

// Q20: Payment channel stub (Lightning-style) in Solidity.
// Line-by-line comments are included for learning.
contract PaymentChannel {
    // Channel parties.
    address public sender;
    address public receiver;
    // Channel expiry for refund.
    uint256 public expiry;

    constructor(address _receiver, uint256 duration) payable {
        // Fund channel on deployment.
        // Set sender and receiver.
        sender = msg.sender;
        receiver = _receiver;
        // Set expiry timestamp.
        expiry = block.timestamp + duration;
    }

    function claim(uint256 amount, bytes calldata signature) external {
        // Receiver claims funds with sender's signed state.
        require(msg.sender == receiver, "Only receiver");
        // Create message for signature verification.
        bytes32 message = keccak256(abi.encodePacked(address(this), amount));
        // Verify sender signature.
        require(recoverSigner(message, signature) == sender, "Invalid sig");
        // Transfer claimed amount.
        payable(receiver).transfer(amount);
    }

    function refund() external {
        // Sender can refund after expiry.
        require(block.timestamp >= expiry, "Not expired");
        require(msg.sender == sender, "Only sender");
        // Refund remaining balance.
        payable(sender).transfer(address(this).balance);
    }

    function recoverSigner(bytes32 message, bytes calldata sig) public pure returns (address) {
        // Recover signer from an Ethereum signed message.
        // Prefix message per EIP-191.
        bytes32 ethHash = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", message));
        // Split signature into r, s, v.
        (bytes32 r, bytes32 s, uint8 v) = splitSig(sig);
        // Recover signer address.
        return ecrecover(ethHash, v, r, s);
    }

    function splitSig(bytes calldata sig) internal pure returns (bytes32 r, bytes32 s, uint8 v) {
        // Extract r, s, v from a 65-byte signature.
        require(sig.length == 65, "Bad sig len");
        // Use assembly to load signature fields.
        assembly {
            r := calldataload(sig.offset)
            s := calldataload(add(sig.offset, 32))
            v := byte(0, calldataload(add(sig.offset, 64)))
        }
        // Normalize v to 27/28.
        if (v < 27) v += 27;
    }
}
