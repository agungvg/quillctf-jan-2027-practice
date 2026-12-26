// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title SpotOracle lending (practice 4, 100 pts)
/// @notice Deposit TOKEN as collateral, borrow ETH up to 75% of its value.
/// The TOKEN price is read live from the trading pool's reserves.
/// @dev Promise: a loan is always backed by collateral worth more than it.
/// Question: the pool holds 100 TOKEN / 100 ETH, the lender holds 500 ETH,
/// and you start with 300 ETH. What is the largest amount (ETH) you can borrow?

contract MiniToken {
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
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
        return true;
    }

    function transferFrom(address from, address to, uint256 amount) external returns (bool) {
        allowance[from][msg.sender] -= amount;
        balanceOf[from] -= amount;
        balanceOf[to] += amount;
        return true;
    }
}

/// @notice Constant-product pool, no fee. Price = ETH reserve / TOKEN reserve.
contract Pool {
    MiniToken public token;
    uint256 public tokenReserve;
    uint256 public ethReserve;

    constructor(MiniToken token_) payable {
        token = token_;
        ethReserve = msg.value;
    }

    function seedTokens(uint256 amount) external {
        token.transferFrom(msg.sender, address(this), amount);
        tokenReserve += amount;
    }

    function price() public view returns (uint256) {
        return ethReserve / tokenReserve;
    }

    function swapEthForToken() external payable returns (uint256 out) {
        uint256 k = tokenReserve * ethReserve;
        uint256 newEth = ethReserve + msg.value;
        uint256 newToken = k / newEth;
        out = tokenReserve - newToken;
        tokenReserve = newToken;
        ethReserve = newEth;
        token.transfer(msg.sender, out);
    }
}

contract SpotLender {
    MiniToken public token;
    Pool public pool;
    mapping(address => uint256) public collateral;
    mapping(address => uint256) public debt;

    constructor(MiniToken token_, Pool pool_) payable {
        token = token_;
        pool = pool_;
    }

    function depositCollateral(uint256 amount) external {
        token.transferFrom(msg.sender, address(this), amount);
        collateral[msg.sender] += amount;
    }

    function borrow(uint256 amount) external {
        uint256 value = collateral[msg.sender] * pool.price();
        require(debt[msg.sender] + amount <= (value * 75) / 100, "undercollateralised");
        debt[msg.sender] += amount;
        (bool sent,) = msg.sender.call{value: amount}("");
        require(sent, "payment failed");
    }
}
