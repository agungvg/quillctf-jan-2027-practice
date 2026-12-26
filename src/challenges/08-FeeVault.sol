// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title FeeVault (practice 8, 200 pts)
/// @notice Deposit FEE tokens, redeem 1 ETH per token deposited. The FEE
/// token takes a 10% cut of every transfer.
/// @dev Promise: ETH only leaves against tokens the vault actually received.
/// Question: you hold 100 FEE and the vault holds plenty of ETH. What is
/// the largest amount (ETH, whole units) you can redeem?

contract FeeToken {
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    function mint(address to, uint256 amount) external {
        balanceOf[to] += amount;
    }

    function approve(address spender, uint256 amount) external returns (bool) {
        allowance[msg.sender][spender] = amount;
        return true;
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        _move(msg.sender, to, amount);
        return true;
    }

    function transferFrom(address from, address to, uint256 amount) external returns (bool) {
        allowance[from][msg.sender] -= amount;
        _move(from, to, amount);
        return true;
    }

    function _move(address from, address to, uint256 amount) internal {
        balanceOf[from] -= amount;
        balanceOf[to] += (amount * 90) / 100; // 10% fee vanishes
    }
}

contract FeeVault {
    FeeToken public token;
    mapping(address => uint256) public credit;

    constructor(FeeToken token_) payable {
        token = token_;
    }

    function deposit(uint256 amount) external {
        token.transferFrom(msg.sender, address(this), amount);
        credit[msg.sender] += amount * 1 ether; // 1 token = 1 ETH of credit
    }

    function redeemEth(uint256 amount) external {
        require(credit[msg.sender] >= amount, "not enough credit");
        credit[msg.sender] -= amount;
        (bool sent,) = msg.sender.call{value: amount}("");
        require(sent, "payment failed");
    }
}
