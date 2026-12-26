// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Lottery (practice 7, 200 pts)
/// @notice Pay 0.1 ETH, guess a number from 0 to 999. A correct guess wins
/// the whole pot. The winning number is drawn from the previous block.
/// @dev Promise: nobody can know the winning number before guessing.
/// Question: the pot holds 3 ETH. What is the largest profit (ETH) one
/// guess can make?
contract Lottery {
    constructor() payable {}

    function guess(uint256 number) external payable returns (bool won) {
        require(msg.value == 0.1 ether, "ticket is 0.1 ETH");
        uint256 winning = uint256(keccak256(abi.encodePacked(blockhash(block.number - 1), address(this)))) % 1000;
        if (number == winning) {
            (bool sent,) = msg.sender.call{value: address(this).balance}("");
            require(sent, "payment failed");
            return true;
        }
        return false;
    }
}
