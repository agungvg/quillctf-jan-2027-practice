// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title DelegateProxy (practice 6, 200 pts)
/// @notice A proxy wallet. Admin calls are forwarded to the logic contract,
/// which runs against the proxy's storage. Only the owner can empty it.
/// @dev Promise: only the owner can change who the owner is.
/// Question: the proxy holds 7 ETH. What is the largest amount (ETH) an
/// outsider can take?

contract WalletLogic {
    address public owner; // slot 0, mirrors the proxy layout

    function setOwner(address newOwner) external {
        owner = newOwner;
    }
}

contract DelegateProxy {
    address public owner; // slot 0
    address public logic; // slot 1

    constructor(address owner_, address logic_) payable {
        owner = owner_;
        logic = logic_;
    }

    function empty() external {
        require(msg.sender == owner, "only owner");
        (bool sent,) = msg.sender.call{value: address(this).balance}("");
        require(sent, "payment failed");
    }

    fallback() external {
        (bool ok, bytes memory data) = logic.delegatecall(msg.data);
        require(ok, "delegatecall failed");
        assembly {
            return(add(data, 0x20), mload(data))
        }
    }

    receive() external payable {}
}
