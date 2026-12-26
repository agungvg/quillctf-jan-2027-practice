// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title InitWallet (practice 2, 100 pts)
/// @notice A wallet set up once at deployment; only its owner can empty it.
/// @dev Promise: setup happens exactly once, by the deployer.
/// Question: the wallet holds 5 ETH and was already set up for its owner.
/// What is the largest amount (ETH) an outsider can take?
contract InitWallet {
    address public owner;

    constructor(address owner_) payable {
        owner = owner_;
    }

    /// @notice Set the wallet up. Called once by the deployer.
    function initialize(address owner_) external {
        owner = owner_;
    }

    function empty() external {
        require(msg.sender == owner, "only owner");
        (bool sent,) = msg.sender.call{value: address(this).balance}("");
        require(sent, "payment failed");
    }
}
