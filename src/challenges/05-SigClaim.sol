// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title SigClaim (practice 5, 100 pts)
/// @notice The signer approves a payout by signing (claimant, amount).
/// Present the signature to collect your approved payout.
/// @dev Promise: one approval pays out once.
/// Question: the contract holds 10 ETH and the signer approved you for
/// exactly 1 ETH, once. What is the largest amount (ETH) you can collect?
contract SigClaim {
    address public signer;

    constructor(address signer_) payable {
        signer = signer_;
    }

    function claim(uint256 amount, uint8 v, bytes32 r, bytes32 s) external {
        bytes32 digest = keccak256(abi.encodePacked(msg.sender, amount));
        require(ecrecover(digest, v, r, s) == signer, "bad signature");
        (bool sent,) = msg.sender.call{value: amount}("");
        require(sent, "payment failed");
    }
}
