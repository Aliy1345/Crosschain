// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LockContract {
    event Locked(address user, uint amount);

    function lock() public payable {
        require(msg.value > 0, "Send ETH");
        emit Locked(msg.sender, msg.value);
    }
}
