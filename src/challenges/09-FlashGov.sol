// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title FlashGov (practice 9, 200 pts)
/// @notice Token holders vote on spending the treasury. A proposal passes
/// with over 500,000 votes and can then be executed by anyone. A flash
/// lender rents out GOV tokens for a single transaction.
/// @dev Promise: only real, committed holders can spend the treasury.
/// Question: the treasury holds 20 ETH, you hold 0 GOV, and the flash
/// lender holds 600,000 GOV of 1,000,000. What is the largest amount
/// (ETH) you can take in one transaction?

contract GovToken {
    mapping(address => uint256) public balanceOf;

    function mint(address to, uint256 amount) external {
        balanceOf[to] += amount;
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
        return true;
    }
}

interface IFlashReceiver {
    function onFlashLoan(uint256 amount) external;
}

contract FlashLender {
    GovToken public token;

    constructor(GovToken token_) {
        token = token_;
    }

    function flashLoan(uint256 amount) external {
        uint256 before = token.balanceOf(address(this));
        token.transfer(msg.sender, amount);
        IFlashReceiver(msg.sender).onFlashLoan(amount);
        require(token.balanceOf(address(this)) >= before, "loan not repaid");
    }
}

contract Governor {
    GovToken public token;
    uint256 public votesFor;
    mapping(address => bool) public voted;

    constructor(GovToken token_) payable {
        token = token_;
    }

    function castVote() external {
        require(!voted[msg.sender], "already voted");
        voted[msg.sender] = true;
        votesFor += token.balanceOf(msg.sender);
    }

    function execute(address payable to) external {
        require(votesFor > 500_000, "proposal has not passed");
        (bool sent,) = to.call{value: address(this).balance}("");
        require(sent, "payment failed");
    }
}
