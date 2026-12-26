// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title ShareVault (practice 3, 100 pts)
/// @notice Deposit ETH, get shares priced by the vault's balance. Redeem
/// shares for a proportional slice of the vault.
/// @dev Promise: every deposit mints shares worth what was deposited.
/// Question: you move first with 1,001 wei, then a victim deposits 999 wei.
/// What is the largest final balance (wei) you can end with?
contract ShareVault {
    uint256 public totalShares;
    mapping(address => uint256) public shares;

    receive() external payable {}

    function deposit() external payable returns (uint256 minted) {
        uint256 balanceBefore = address(this).balance - msg.value;
        minted = totalShares == 0 ? msg.value : (msg.value * totalShares) / balanceBefore;
        shares[msg.sender] += minted;
        totalShares += minted;
    }

    function redeem(uint256 amount) external returns (uint256 paid) {
        require(shares[msg.sender] >= amount, "not enough shares");
        paid = (amount * address(this).balance) / totalShares;
        shares[msg.sender] -= amount;
        totalShares -= amount;
        (bool sent,) = msg.sender.call{value: paid}("");
        require(sent, "payment failed");
    }
}
