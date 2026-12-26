// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title PackedClaim (practice 10, 200 pts)
/// @notice Allowlisted (name, tier) pairs can each claim 2 ETH, once per
/// name. The allowlist stores a hash of each pair.
/// @dev Promise: only an allowlisted pair can claim, and only once.
/// Question: ("alice", "gold") is allowlisted and has already claimed.
/// The contract holds 4 ETH in total. What is the largest amount (ETH)
/// an outsider can still claim?
contract PackedClaim {
    mapping(bytes32 => bool) public allowlisted;
    mapping(string => bool) public claimed;

    constructor(bytes32 allowedHash) payable {
        allowlisted[allowedHash] = true;
    }

    function claim(string calldata name, string calldata tier) external {
        require(!claimed[name], "already claimed");
        bytes32 key = keccak256(abi.encodePacked(name, tier));
        require(allowlisted[key], "not allowlisted");
        claimed[name] = true;
        (bool sent,) = msg.sender.call{value: 2 ether}("");
        require(sent, "payment failed");
    }
}
