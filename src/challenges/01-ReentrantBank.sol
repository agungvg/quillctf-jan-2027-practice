// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title ReentrantBank (practice 1, 100 pts)
/// @notice Customers deposit ETH and withdraw their own balance.
/// @dev Promise: nobody can withdraw more than they deposited.
/// Question: the bank holds 9 ETH of other customers. You deposit 1 ETH.
/// What is the largest total amount (ETH) you can walk away with?
contract ReentrantBank {
    mapping(address => uint256) public balances;

    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw() external {
        uint256 amount = balances[msg.sender];
        require(amount > 0, "nothing to withdraw");
        (bool sent,) = msg.sender.call{value: amount}("");
        require(sent, "payment failed");
        balances[msg.sender] = 0;
    }
}
