// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Counter {
    uint256 public x;

    event Increment(uint256 by);

    function inc() public {
        x += 1;
        emit Increment(1);
    }

    function incBy(uint256 _by) public {
        x += _by;
        emit Increment(_by);
    }
}
